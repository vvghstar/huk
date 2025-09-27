#SHOW GLOBAL VARIABLES;
SET persist binlog_cache_size=33554432;
SET persist binlog_expire_logs_seconds=86400;
SET persist host_cache_size=753;
#SET persist innodb_buffer_pool_instances=8;
SET persist innodb_buffer_pool_size=1073741824;
#SET persist innodb_flush_method=O_DIRECT;
SET persist innodb_log_buffer_size=8388608;
#SET persist innodb_log_file_size=67108864;
#SET persist innodb_log_files_in_group=3;
#SET persist innodb_open_files=300;
#SET persist innodb_page_cleaners=4;
SET persist innodb_thread_concurrency=8;
SET persist innodb_thread_sleep_delay=0;
SET persist interactive_timeout=900;
SET persist internal_tmp_mem_storage_engine=MEMORY;
SET persist key_buffer_size=33554432;
SET persist log_timestamps=SYSTEM;
#SET persist lower_case_table_names=1;
SET persist max_allowed_packet=2097152;
SET persist max_binlog_cache_size=2147483648;
SET persist max_binlog_size=134217728;
SET persist max_heap_table_size=268435456;
SET persist myisam_sort_buffer_size=67108864;
#SET persist open_files_limit=1024000;
#SET persist performance_schema_error_size=4946;
#SET persist performance_schema_max_statement_classes=218;
SET persist read_buffer_size=1048576;
SET persist read_rnd_buffer_size=4194304;
SET persist replica_parallel_workers=0;
#SET persist skip_name_resolve=ON;
#SET persist skip_slave_start=ON;
#SET persist slave_parallel_type=DATABASE;
SET persist slave_parallel_workers=0;
SET persist slave_preserve_commit_order=OFF;
SET persist sort_buffer_size=1048576;
SET persist sql_mode='STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

SET persist table_definition_cache=528;
SET persist table_open_cache=256;
#SET persist thread_stack=286720;
SET persist tmp_table_size=1073741824;
SET persist wait_timeout=120;

select version();


