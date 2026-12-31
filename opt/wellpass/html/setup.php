<?php 
$hostName = gethostname();
$hostIp = gethostbyname($hostName);
$server_ip = shell_exec('hostname -I');
?>
<html>
<body>
<h2 style="text-align: center;"><strong>WellPass Monitor Station Setup Page</strong></h2>
<p style="text-align: center;">Looks like you're setting up this monitor station for the first time, so lets get you started on getting things up and running.</p>
<p style="text-align: center;"> </p>
<ol>
<li>Make sure that you have the <strong>UniFi Controller's IP address</strong>, this is visible via the small control panel on the device itself.</li>
<li>Make sure that you have the correct credentials for the person who is going to log into the monitoring station.</li>
<li>Connect to the monitor station via SSH to this IP address:<b><?php print "$server_ip"; ?></b></li>
<li>You can also make sure that the device appears in the UniFi clients list, look for<b> <?php print "$hostName"; ?></b></li>  
<li>When prompted for the credentials, please refer to OnePassword for the correct information.</li>
<li>Once logged in via SSH, you will be presented with the admin menu to configure the monitoring station.</li>
<li>Set the appropriate information for the UniFi server via the admin menu and restart the browser.</li>
<li>If you reboot the device at this point, you will lose this setup page and it will connect to the Unifi system. Please make sure you have everything set correctly before you reboot.</li>
<li>Make sure that you assign this device a <strong>FIXED IP ADDRESS</strong> in the UniFi control panel.</li>
</ol>
</body>
</html>
