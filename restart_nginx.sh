#!/bin/bash
# Bonus task: restart Nginx service and show status
echo "Restarting Nginx service..."
sudo systemctl restart nginx
sudo systemctl status nginx --no-pager
echo "Done."
