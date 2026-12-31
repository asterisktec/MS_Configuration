<?php
$hostName = gethostname();
$hostIp = gethostbyname($hostName);
$server_ip = shell_exec('hostname -I');
?>
<h2 style="text-align: center;"><strong>WellPass Monitor Station Setup Page</strong></h2>
<p style="text-align: center;">Looks like you're setting up this monitor station for the first time, so lets get you started on getting things up and running.</p>
<ol>
<li>Make sure that you have the UniFi Controller's IP address, this is visible via the small control panel on the device itself.</li>
<li>Make sure that you have the correct credentials for the person who is going to log into the monitoring station.</li>
<li>Connect to the monitor station via SSH to this IP address: <?php print "$server_ip"; ?></li>
<li>When prompted for the credentials, please refer to OnePassword for the correct information.</li>
<li>Once logged in via SSH, you will be presented with the main menu.<img src="main_menu.png" alt="" /></li>
<li>Set the appropriate information for the UniFi server and restart the browser.</li>
<li>Make sure that you assign this device a FIXED IP ADDRESS in the UniFi control panel<img src="fixed_ip.png" alt="" />.</li>
</ol>
