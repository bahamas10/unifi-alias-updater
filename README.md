unifi-alias-updater
===================

Simple bash scripts to synchronize [Unifi Network](https://ui.com) devices
aliases with what is in DNS.

Usage
-----

You'll need `curl`, `dig`, and `jq` for these scripts to work properly.

To get started clone this repo and modify the `conf` file to suit for
environment:

```
git clone git@github.com:bahamas10/unifi-alias-updater.git
cd unifi-alias-updater
cp conf.dist conf
vim conf
```

Then, run the `login` script to login in and store the cookie and tokens needed
for subsequent requests.  In my personal testing the cookie returned during the
auth seems to work for about an hour.

```
$ ./login
logging in to https://unifi.rapture.com as dave
done: data written to cookies.txt and headers.txt
```

Finally, run the `update-names` script to actually update the names on unifi
with the name we find in DNS:

```
$ ./update-names
pulling all devices from https://unifi.rapture.com...  done: written to devices.json
getting DNS name for 10.0.1.134... sonos-play3-garage.rapture.com
updating unifi name to sonos-play3-garage.rapture.com... done
-------
getting DNS name for 10.0.5.66... shelly-outside-house-front-door-light.rapture.com
updating unifi name to shelly-outside-house-front-door-light.rapture.com... done
-------
...
```

This script works by looping all devices found in unifi (stored in devices.json
for you to inspect) and reverse DNS looking up the IP address and using the name
if found.

Why Did You Make This?
-----------------------

See [my
post](https://www.reddit.com/r/Ubiquiti/comments/1n6vgb0/is_it_possible_to_set_device_aliases/)
on Reddit to understand why I wrote this.

> Is it possible to set device "aliases" programmatically?
>
> hey all,
>
> I have a large number of unifi devices at my house: multiple wifi access points,
> switches, cameras, and a cloudkey 2. Here's the thing: I *don't* have a unifi
> gateway or DNS server. My question is: when I'm looking at all of the clients
> that are connected on my network through the unifi network web interface almost
> none of the clients have meaningful names. I *do* have meaningful names managed
> outside of my unifi setup - I keep track of all my devices with their names, mac
> addresses, and IP addresses, and use that to provision my DNS and DHCP servers.
>
> Is there an easy way to feed this information into my cloudkey so it can have
> better/pretty names for each client when viewed from the web interface? Unifi
> let's me set "aliases" for clients, which is great, but i have almost 100+ and
> would like a more automated way to just say "loop this list and set aliases"
> instead of having to do it manually. I'm currently looking into any APIs to do
> this - I also don't mind if I have to `ssh` into the cloud key to do that. Or
> even better, can I just tell the cloud key to use my local DNS server to resolve
> clients based on IP addresses?
>
> Does anyone have any suggestions?

License
-------

MIT License
