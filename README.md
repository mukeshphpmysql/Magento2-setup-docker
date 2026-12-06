# Magento2-setup-docker
Quick setup of Magento using docker compose
--
Prerequisite: Make sure you have installed docker and docker compose in your system.

**Step1**:  Clone the repo.

            git clone <repourl>

**Step2**:  run this command on the terminal

            docker-compose up -d

**Step3**:  Need to go to inside the container

            docker-compose exec php bash

**Step4**:  Inside the container command prompt run below commands to install composer, then clone Magento and final install Magento command

            curl -sS https://getcomposer.org/installer | php

            mv composer.phar /usr/local/bin/composer
            
            cd /var/www/html

            composer create-project --repository=https://repo.magento.com/ magento/project-community-edition= 2.4.9  .

            COMPOSER_MEMORY_LIMIT=-1 php -d memory_limit=2G bin/magento setup:install --base-url=http://localhost:8080 --db-host=db --db-name=magento --db-user=magento_user --db-password=magento_password --admin-firstname=Admin --admin-lastname=Admin --admin-email=admin@example.com --admin-user=admin --admin-password=admin1234 --language=en_US --currency=USD --timezone=America/New_York --use-rewrites=1 --search-engine=opensearch --opensearch-host=opensearch --opensearch-port=9200



