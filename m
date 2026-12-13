Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175076;
	b=Ehtza9g1PO0xoG0ONwp/RWAVSeMKi62xthJWBjJ606AxPhstUB9u1NEKqJSZNpMCm5bV
	 zOUmKGTXUyI/DkN+z5pm+kP0RHn19bzG8kIlJiSivfTWuoiqB06eaDLeG6ehd/e2jwKIG
	 mll6L7wGB0WGtkEAyPd22QOtLxhmjVIQMgCL76viBgguvphuAIC/UYaviyWU3CT4FW35M
	 yYTl/+idfPYTvYTmseFLTVM3q7BBlNW8GOuIkmavMuiHsJwH+MRYVEC2lUPIowM2t1P7Q
	 W4lb1HATERsZTvOziqCvdh5k72ayYaLzt/oV0LholWPa6C83AB+0j0afRuRkDktYxTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175076;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vwyNZk4Dy339PEuRUbbMhSNdjurznzYEEnAI8a+Mt68=;
	b=F0yUioHvJepZY3iZ8dGcoTbS5iIzxLbo4d05B41BkCNCf71ePfSUC57Gmr4YGT3gwtco
	 FGTbyU0h+jCk4d3pl6S2QqjGsdFBzfHz4RTd/9fkRV9xvIDj2iDRw4VwIjfb8Dxc1cVg5
	 GYXpcnp0HZx3Z786yAc9kT8RmRsgm12DNxSJycbrixyABDYJS2NotDudHMmt7IdeM+xLJ
	 2HWl+5FuIf5HT4dzKM+93l3EVQ3ZxSwGZU6e7KNr1enPGs8L1+5R2mCA54RlVeOUGgC5P
	 fLT4XlNUTwCUMhNw8qcvRYJ49fbUFs3SSSmnaN658VRephhcMsPkegxmGTKLM5L4RkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDPDrVGV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C839606A31D;
	Sun, 13 Dec 2026 15:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDPDrVGV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80441F00936;
	Sun, 13 Dec 2026 15:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175076;
	bh=vwyNZk4Dy339PEuRUbbMhSNdjurznzYEEnAI8a+Mt68=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PDPDrVGV9+H7UVrNqDjl2dcxSKxdCZleCqWhzwPk6+OEyUe0mM2fkDBcuztyPY72C
	 MLi4HBCqhbnbutvLeNC5bHs9WvaLT8o0Lnkm05mr0dc2DsnpvLSTX6bH3XvDa6JHgA
	 Ffb9vZttz0IJI2YC6tWolyUnXWNyIJD9cKxobNZuCMHNlOY4KqzcEEqYIlDoB3aeyq
	 EAKWHBCAaxxfaoLiTLvK7RyGpt0K7XWmO5sStpQ0hpc23hWMZ9KH5wyrsAGpQjeL4y
	 u6BiaT0JFUR/oUsNjA8+Jc7RlgiBJy42hQqQcYKW9g2lMK7QBUQAuOs2Kp48yi/PAg
	 0cpExWnSP7tIg==
Subject: Re: [PATCH net v3 01/10] ice: replay UDP tunnel ports after a core or
 global reset
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 henry.w.tieman@intel.com, anirudh.venkataramanan@intel.com,
 michal.swiatkowski@linux.intel.com, jbrandeb@kernel.org,
 preethi.banala@intel.com, kiran.patil@intel.com, dan.nowlin@intel.com,
 stephen@networkplumber.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, alexander.nowlin@intel.com,
 ivecera@redhat.com, aleksandr.loktionov@intel.com
Date: Sun, 13 Dec 2026 15:17:54 +0000
Message-ID: <179717507420.3136.13787179175945983131@kernel.org>
In-Reply-To: <20261209143152.1367868-2-poros@redhat.com>
References: <20261209143152.1367868-2-poros@redhat.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The commit message and the new comment in ice_rebuild()
  (drivers/net/ethernet/intel/ice/ice_main.c) say that reading…
- [High] ice: udp_tunnel_nic_reset_ntf() runs too late in ice_rebuild()

--

ice: replay UDP tunnel ports after a core or global reset

After a CORER, GLOBR or EMPR, ice_rebuild() now calls
udp_tunnel_nic_reset_ntf(). The udp_tunnel_nic core then reprograms the
VXLAN and GENEVE ports that were lost when the DDP package was reloaded.
The call is made under rtnl_lock(), and vsi->netdev is read only once
RTNL is held.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 9644b25e79355..536251abb84e0 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7802,6 +7802,19 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
>  	if (vsi && vsi->netdev)
>  		netif_device_attach(vsi->netdev);
>  
> +	if (vsi && reset_type != ICE_RESET_PFR && !ice_is_safe_mode(pf)) {
> +		struct net_device *netdev;
> +
> +		/* The netdev can be unregistered while this waits for RTNL,
> +		 * so look it up only once the lock is held.
> +		 */
> +		rtnl_lock();
> +		netdev = vsi->netdev;
> +		if (netdev)
> +			udp_tunnel_nic_reset_ntf(netdev);
> +		rtnl_unlock();

[Severity: High]
Is this call too late in ice_rebuild()? By this point, ice_load_pkg()
has already cleared hw->tnl through ice_init_pkg_hints(). The PF VSI
and Flow Director replays then run against an empty tunnel table, and
nothing restores the ports until this call.

ice_vsi_rebuild_by_type(pf, ICE_VSI_PF) replays the advanced switch
rules:

ice_vsi_rebuild_by_type()
  ice_replay_vsi()
    ice_replay_vsi_all_fltr()
      ice_replay_vsi_adv_rule()
        ice_add_adv_rule()
          ice_fill_adv_packet_tun()
            /* returns -EIO when ice_get_open_tunnel_port() fails */

Suppose the PF has a TC flower VXLAN or GENEVE rule. Wouldn't
ice_fill_adv_packet_tun() then return -EIO? ice_rebuild() would take
the err_vsi_rebuild path and set ICE_RESET_FAILED and
ICE_NEEDS_RESTART. It would never reach udp_tunnel_nic_reset_ntf().
That failure predates this patch. Still, it means the problem the
commit message describes stays unfixed whenever tunnel switch rules
are in use.

This patch makes a related Flow Director problem worse.
ice_fdir_replay_fltrs() calls ice_fdir_write_all_fltr(pf, f_rule,
true). That function skips ICE_FD_HW_SEG_TUN while
ice_get_open_tunnel_port(..., TNL_ALL) is false. hw->tnl is
repopulated only a few lines later, so the tunnel segment of each
filter is never programmed.

A later delete goes through ice_ntuple_update_list_entry() ->
ice_fdir_write_all_fltr(pf, old_fltr, false). It now sees an open
port and tries to remove a tunnel rule that was never added. Before
this patch the port stayed closed, so the add and delete paths at
least agreed.

There is also a window where tunnel offload is missing.
ice_vsi_rebuild_by_type() enables the VSI via ice_ena_vsi(), so Rx
tunnel traffic can arrive before the boost TCAM entries exist.

Could the replay be moved ahead of ice_vsi_rebuild_by_type(pf,
ICE_VSI_PF)? ice_udp_tunnel_set_port() -> ice_create_tunnel() appears
to need only the control queues and the reloaded package.

If it moves, one thing needs checking. ice_udp_tunnel_set_port() takes
hw->tnl_lock and issues AQ commands, so the driver has to use
UDP_TUNNEL_NIC_INFO_MAY_SLEEP. For such drivers,
udp_tunnel_nic_reset_ntf() seems to only mark the entries and queue
utn->work on udp_tunnel_nic_workqueue. The ports would then be
programmed asynchronously. They might still be missing from hw->tnl
when the switch and Flow Director replays run, even with the call
moved earlier.

How would the driver make sure the ports are back in hw->tnl before
those replays use it?

[Severity: High]
Does holding RTNL here keep vsi->netdev from being freed? The commit
message says the lookup covers a netdev that is "unregistered and
released while the rebuild waits for the lock". However, only
unregister_netdev() runs under RTNL. The free happens later, without
RTNL:

ice_unload()
  ice_unregister_netdev(vsi)
    unregister_netdev()
      rtnl_unlock()->netdev_run_todo()   /* RTNL released here */
  ice_devlink_destroy_pf_port(pf)
  ice_decfg_netdev(vsi)
    free_netdev(vsi->netdev);
    vsi->netdev = NULL;

The callers of ice_unload() hold only devl_lock.

ice_rebuild() runs from the service task and does not take devl_lock.
The service task is stopped only in ice_deinit_dev(). Both ice_remove()
and ice_devlink_reinit_down() call ice_deinit_dev() after ice_unload().

ice_remove() waits at most ICE_MAX_RESET_WAIT x 100 ms (2 s) for a reset
that is already in progress. The EMPR path in ice_rebuild() sleeps 5 s
on its own. ice_devlink_reinit_down() does not wait at all.

Could this interleaving happen?

CPU0 (ice_remove / devlink reinit)   CPU1 (ice_rebuild, CORER/GLOBR/EMPR)
                                     rtnl_lock()  /* waits */
unregister_netdev()
  rtnl_unlock()
                                     netdev = vsi->netdev; /* non-NULL */
ice_decfg_netdev()
  free_netdev(vsi->netdev);
                                     udp_tunnel_nic_reset_ntf(netdev);

CPU1 could also read vsi->netdev in the gap between free_netdev() and
vsi->netdev = NULL in ice_decfg_netdev().

In either case, __udp_tunnel_nic_reset_ntf() reads dev->udp_tunnel_nic_info
and dev->udp_tunnel_nic from a freed net_device. If that memory has been
reused, utn can be a non-NULL garbage pointer. The code would then call
mutex_lock(&utn->lock) and walk utn->entries through it.

Taking the lookup under RTNL does protect the udp_tunnel_nic state while
the device is still registered. udp_tunnel_nic_unregister() runs under
RTNL and clears dev->udp_tunnel_nic. It does not seem to protect the
net_device itself from being released.

Would a different approach be needed? Some options:
- free and clear vsi->netdev under RTNL
- check reg_state and hold a netdev reference
- stop or flush the service task before ice_unload() unregisters the
  netdev

The unlocked netif_device_attach(vsi->netdev) just above has the same
exposure and predates this patch. The new comment and commit message,
however, say that this case is handled.

> +	}
> +
>  	ice_update_pf_netdev_link(pf);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209143152.1367868-1-poros%40redhat.com
