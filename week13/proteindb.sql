select * from proteins;

explain select * from proteins where pid like "SHT%";

create index idx1 on proteins(pid);
alter table proteins drop index idx1;

create unique index idx2 on proteins(accession);
drop index idx2 on proteins;

create unique index idx3 on proteins(pid,accession);

alter table proteins add constraint acc_pk primary key (accession);

show index from proteins;