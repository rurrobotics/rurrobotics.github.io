alter table public.applications
	drop constraint applications_department_check,
	alter column department set not null,
	add constraint applications_department_check check (
		department in (
			'software',
			'electronics',
			'mechanics',
			'design',
			'marketing',
			'logistics'
		)
	);
