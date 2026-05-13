create or replace function public.delete_current_user_account()
returns jsonb
language plpgsql
security definer
set search_path = public, auth
as $$
declare
  target_user_id uuid := auth.uid();
  target_email text;
begin
  if target_user_id is null then
    raise exception 'You must be signed in to delete your account.';
  end if;

  select email
  into target_email
  from auth.users
  where id = target_user_id;

  if target_email is null then
    raise exception 'Authenticated user not found.';
  end if;

  delete from auth.users
  where id = target_user_id;

  if not found then
    raise exception 'Account deletion failed.';
  end if;

  return jsonb_build_object(
    'deleted_user_id', target_user_id,
    'deleted_email', target_email
  );
end;
$$;

revoke all on function public.delete_current_user_account() from public;
grant execute on function public.delete_current_user_account() to authenticated;
