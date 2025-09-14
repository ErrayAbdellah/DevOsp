# -*- mode: ruby -*-
# vi: set ft=ruby :

# All Vagrant configuration is done below. The "2" in Vagrant.configure
Vagrant.configure("2") do |config|
  
  # Configuration for Web Server (Ubuntu)
  config.vm.define "web-server" do |web|
    web.vm.box = "ubuntu/jammy64"
    
    web.vm.hostname = "web-server"

    web.vm.network "public_network"

    web.vm.network "private_network", ip: "192.168.56.10"

    web.vm.synced_folder "./website", "/var/www/html"
    
    # Spécifications de la machine
    web.vm.provider "virtualbox" do |vb|
      vb.memory = "1024" # 1GB de RAM
      vb.cpus = 1
    end
    
    # Provisioning: Lancer le script pour installer Nginx etc.
    web.vm.provision "shell", path: "scripts/provision-web-ubuntu.sh"
  end


  # Configuration for Database Server (CentOS)
  config.vm.define "db-server" do |db|
    
    db.vm.box = "generic/centos9s"

    db.vm.hostname = "db-server"

    db.vm.network "private_network", ip: "192.168.56.20"

    db.vm.network "forwarded_port", guest: 3306, host: 3307
    
    db.vm.provider "virtualbox" do |vb|
      vb.memory = "1024" 
      vb.cpus = 1
    end

    db.vm.provision "shell", path: "scripts/provision-db-centos.sh"
  end
end
