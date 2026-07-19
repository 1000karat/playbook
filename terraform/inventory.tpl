[bastion]
bastion ansible_host=${bastion_ip}


[clickhouse]
clickhouse ansible_host=${clickhouse_ip}


[vector]
vector ansible_host=${vector_ip}


[lighthouse]
lighthouse ansible_host=${lighthouse_ip}


[all:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=~/.ssh/id_rsa


[clickhouse:vars]
ansible_ssh_common_args='-o ProxyJump=ubuntu@${bastion_ip}'


[vector:vars]
ansible_ssh_common_args='-o ProxyJump=ubuntu@${bastion_ip}'


[lighthouse:vars]
ansible_ssh_common_args='-o ProxyJump=ubuntu@${bastion_ip}'