Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768559;
	b=k9BorX+8hxIeXIwmlmEc0AHJNcwD4Fv59mJ6swKqra7xO7JHEMNilRj5kA5wLJLMgSId
	 nMOJBpSz0pJ89agzBBJwjvPdSFKIK69S43TewPyEUofyZOeNtq3ujMlfmmA5tUF/BNErr
	 N1bQaWNLcIBTTdG4ddETsCbuvK6Nhts+Wmvrch3pDtfiGfPbIjuu6tkPbYOHu1L0te72B
	 uxvPRjnFOJpAh5cmh/YRUah7fy6f437JiUFb++gesXc/YuGLwS1qnJCSY3yZHi1BmZWaB
	 N/sUBqZ7EKfS7fRfOrgKyDdkA8kJe4fe0+F/QA9hkYPzttPXu6O17rGR/zLy1XEjuPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768559;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oJV8kxoGs28UJeHifplfgx2yarkAV2/GGODme+/YF0Q=;
	b=MzbNaz2cIvC7xG5Gj3qFYDr1d3o5Rh4O1GPOf8RqSrpteggY+qHE9oadsAF/FfBZzgSA
	 fmelRmID5HlbWDvF+ZwuvqfuGh1gAdj0gxWEFxBPGXmZSJPTmGXVTAN3V0I6Bu2bJtkJV
	 Ex0k0hlZPlTe+wlWv2javOQsl9hCtFGyHk3mybSNH/JH/RfMGyspkjncvztmnpzM1vvoE
	 cKoMt2u7+QVdLcB2MS6/C4ehnDnBI/qqfBpBphvbznE2i4kcmPkMUfOVAF8CRXRGsU+hC
	 Xz7H00QxpySzYTb0/g3r4p3XcbwoAOluUQ/RwcTmLCYd9FxXPRfW2sI+7/144Zr7Knw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O2O/99s9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B40606A330;
	Tue,  8 Dec 2026 22:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2O/99s9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90C7D1F0092B;
	Tue,  8 Dec 2026 22:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768559;
	bh=oJV8kxoGs28UJeHifplfgx2yarkAV2/GGODme+/YF0Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=O2O/99s9cMJbhH/xmcQ8n/ChuxO0rdMsdKv6PTD4xwjobPh+LiaSG0MD4Wui197Ve
	 QAMMRpxvtNbwl5nAvXNy+JK2LtCl92a7Jky9WWk2pJMiXfPhXMVq1foGoNw4wuPt8G
	 bIpufsq3Sh/7her8YVzA4hiOWCxQLvjpyRNo9nATG4DWGnYe629XEPPkyH/fbdRXK7
	 wxvZ/G7nq/SDmxz3V8peYgKPOy+K4TFsLC92HRN7zulcm5kpjH0cVZsf91vJAM8257
	 RGPMW1md8qsb+iid69BH4SqZSm5OE21GHcGcNKp01bBYJtWCXn+/MeoFGANkLn6mSg
	 RLazG89XxFmIg==
Subject: Re: [PATCH net v2 01/10] ice: replay UDP tunnel ports after a core or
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
 aleksandr.loktionov@intel.com, ivecera@redhat.com
Date: Tue, 08 Dec 2026 22:22:37 +0000
Message-ID: <179676855713.3148.7556078167147902437@kernel.org>
In-Reply-To: <20261207102028.1027184-2-poros@redhat.com>
References: <20261207102028.1027184-2-poros@redhat.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] ice_rebuild() (drivers/net/ethernet/intel/ice/ice_main.c:7805)
  now calls udp_tunnel_nic_reset_ntf(vsi->netdev) from the service task…
- [High] ice: udp_tunnel_nic_reset_ntf() runs too late in ice_rebuild()
- [Low] The patch carries `Fixes: a4e82a81f573` (v5.8), so it is a stable
  candidate for every LTS tree from 5.10 to 6.12.
- [Low] In ice_rebuild(), the only gate on the new
  udp_tunnel_nic_reset_ntf() call is reset_type != ICE_RESET_PFR.

--

ice: replay UDP tunnel ports after a core or global reset

This patch calls udp_tunnel_nic_reset_ntf() from ice_rebuild() after a
CORER, GLOBR or EMPR. The udp_tunnel_nic core then reprograms the VXLAN
and GENEVE ports that were lost when the DDP package was reloaded. PF
resets are left alone because they keep the package and the tunnel table.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 9644b25e79355..b32b532ec3017 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7799,8 +7799,11 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
>  		ice_rebuild_arfs(pf);
>  	}
>  
> -	if (vsi && vsi->netdev)
> +	if (vsi && vsi->netdev) {
>  		netif_device_attach(vsi->netdev);
> +		if (reset_type != ICE_RESET_PFR)
> +			udp_tunnel_nic_reset_ntf(vsi->netdev);

[Severity: High]
Does this call come too late in ice_rebuild()?

For CORER, GLOBR and EMPR, ice_load_pkg() -> ice_init_pkg() ->
ice_init_pkg_hints() clears hw->tnl near the top of ice_rebuild(). The
ports are only restored here, after ice_vsi_rebuild_by_type(pf,
ICE_VSI_PF) and ice_fdir_replay_fltrs() have already run. Both of those
look up the open tunnel ports through ice_get_open_tunnel_port().

ice_vsi_rebuild_by_type() replays the switch rules through this chain:

  ice_replay_vsi()
    ice_replay_vsi_all_fltr()
      ice_replay_vsi_adv_rule()
        ice_add_adv_rule()
          ice_fill_adv_packet_tun()

Take an ICE_SW_TUN_VXLAN or ICE_SW_TUN_GENEVE rule, such as a tc flower
filter on the PF VSI that matches on a tunnel. For that rule,
ice_fill_adv_packet_tun() returns -EIO when ice_get_open_tunnel_port()
finds no port.

hw->tnl is still empty at that point, so the replay fails and
ice_rebuild() jumps to err_vsi_rebuild. That sets ICE_RESET_FAILED and
ICE_NEEDS_RESTART, and the new udp_tunnel_nic_reset_ntf() call is never
reached. The interface then stays down until the driver is reloaded.

The same thing happened before this patch, because the ports were never
restored at all. But the patch is meant to make tunnel offloads survive
these resets. With the call placed here, the configuration that uses
tunnel rules still breaks.

Flow Director has a quieter version of the same problem.
ice_fdir_replay_fltrs() -> ice_fdir_write_all_fltr() skips the
ICE_FD_HW_SEG_TUN segment when ice_get_open_tunnel_port(..., TNL_ALL)
returns false. The tunneled half of each ntuple filter is therefore
silently not reprogrammed. A few lines later this call brings the ports
back.

When such a filter is deleted later, ice_fdir_write_all_fltr() sees an
open port and tries to remove a tunnel entry that was never programmed.
Hardware and hw->fdir_list_head no longer agree.

There is also a smaller issue. ice_vsi_rebuild_by_type() enables the PF
VSI via ice_ena_vsi(), so Rx traffic flows before the boost TCAM
entries are back.

ice_udp_tunnel_set_port() -> ice_create_tunnel() -> ice_update_pkg()
only seems to need the control queues and the reloaded package. Could
the replay move up so it runs before ice_vsi_rebuild_by_type(pf,
ICE_VSI_PF), for example right after the package reload?

If the udp_tunnel_nic core cannot be asked to sync that early, for
instance while the netdev is still detached, would ice need to restore
hw->tnl itself before the switch and Flow Director replays?

[Severity: High]
Can this race with udp_tunnel_nic_unregister() and access a freed
struct udp_tunnel_nic?

ice_rebuild() runs from the service task without RTNL.
__udp_tunnel_nic_reset_ntf() reads the pointer without a lock and then
takes a mutex that lives inside the object it points to:

net/ipv4/udp_tunnel_nic.c:__udp_tunnel_nic_reset_ntf() {
    ...
	utn = dev->udp_tunnel_nic;
	if (!utn)
		return;

	mutex_lock(&utn->lock);
    ...
}

On the unregister side, which holds RTNL from unregister_netdev(), utn is
freed before the pointer is cleared:

net/ipv4/udp_tunnel_nic.c:udp_tunnel_nic_unregister() {
    ...
	cancel_delayed_work_sync(&utn->work);

	udp_tunnel_nic_free(utn);
release_dev:
	dev->udp_tunnel_nic = NULL;
    ...
}

utn->lock serializes table operations, but it cannot keep the object that
contains it alive. Only RTNL orders a reader against this free.

In ice_remove(), the netdev is unregistered before the service task is
stopped:

ice_remove()
  ice_unload()
    ice_unregister_netdev()
      unregister_netdev()
        udp_tunnel_nic_unregister()   frees utn
  ice_deinit()                        sets ICE_SERVICE_DIS / ICE_DOWN
    ice_deinit_dev()
      ice_service_task_stop()

Firmware or another PF can raise a CORER, GLOBR or EMPR during
ice_unload(). That would still schedule ice_service_task() ->
ice_reset_subtask() -> ice_rebuild(). ice_rebuild() checks ICE_DOWN only
on entry, and for EMPR it first sleeps for ICE_EMP_RESET_SLEEP_MS.

The rebuild could then:

- load utn and block on utn->lock while unregister holds it,
- walk utn->entries and call the ice set_port callbacks while
  udp_tunnel_nic_free() runs,
- call mutex_unlock() on freed memory.

The kernel-doc for udp_tunnel_nic_reset_ntf() in include/net/udp_tunnel.h
still says:

 * This function must be called with rtnl lock held, and will issue all
 * the callbacks before returning.

The commit message says:

    No rtnl_lock is needed since commit 1ead7501094c
    ("udp_tunnel: remove rtnl_lock dependency").

Is that accurate? Commit 1ead7501094c replaced RTNL with utn->lock for
serializing table operations. It does not seem to protect the lifetime of
utn when the caller does not hold RTNL.

The i40e fix cited in the commit message takes RTNL around the same call:

drivers/net/ethernet/intel/i40e/i40e_main.c:i40e_rebuild() {
    ...
	if (!lock_acquired)
		rtnl_lock();

	/* repopulate tunnel port filters */
	udp_tunnel_nic_reset_ntf(main_vsi->netdev);
    ...
}

mlx5e and qede also take RTNL around this call. Would it be safer to wrap
it in rtnl_lock()/rtnl_unlock() here too?

A later patch in the series reorders ice_remove() by moving
ice_setup_mc_magic_wake() earlier. The call site stays the same, and so
does the order of unregister and service task stop. The window still
seems open at the end of the series.

[Severity: Low]
This patch has a Fixes: tag for a4e82a81f573 ("ice: Add support for tunnel
offloads"), which makes it a stable candidate for the 5.10 through 6.12
LTS trees. Is it safe to backport there as is?

Before 1ead7501094c, __udp_tunnel_nic_reset_ntf() started with
ASSERT_RTNL(). RTNL was the only serialization for the udp_tunnel_nic
tables, and the sync work ran under rtnl_lock().

The ice_rebuild() context is unchanged in those trees, so a clean
cherry-pick would trigger the ASSERT_RTNL() warning. It would also race
the table walk and the set_port callbacks against RTNL-protected updates
and the sync work.

The tags don't mention the dependency on 1ead7501094c. They also don't say
that older trees need the call wrapped in rtnl_lock()/rtnl_unlock(), as
i40e_rebuild() does. Taking RTNL here, as suggested above, would make the
backport safe as well.

[Severity: Low]
Should this replay be skipped if the PF fell into safe mode earlier in the
same rebuild?

For non-PFR resets, ice_rebuild() reloads the package earlier:

	if (!ice_is_safe_mode(pf)) {
		...
		else
			/* Reload DDP Package after CORER/GLOBR reset */
			ice_load_pkg(NULL, pf);
	}

If that reload fails, ice_load_pkg() puts the PF into safe mode:

	if (!ice_is_init_pkg_successful(state)) {
		/* Safe Mode */
		clear_bit(ICE_FLAG_ADV_FEATURES, pf->flags);
		return;
	}

The netdev's udp_tunnel_nic registration and hw->tnl are kept.
ice_init_pkg_hints() runs before the download, so the entries still look
valid.

The new call then runs ice_udp_tunnel_set_port() -> ice_create_tunnel() ->
ice_update_pkg() for every previously offloaded port. Each one sends a
boost TCAM package update AdminQ command to firmware that has no DDP
package active.

The likely result is failed AQ commands and repeated "Error adding UDP
tunnel" and "UDP tunnel port sync failed" messages. If firmware accepted
the update, hw->tnl.tbl[].port would report the ports as offloaded while
the device is in safe mode.

Before this patch, the rebuild path never touched the boost TCAM. A user
adding a new VXLAN or GENEVE port could already reach ice_create_tunnel()
in safe mode, though.

Would adding !ice_is_safe_mode(pf) to the condition avoid this?

> +	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207102028.1027184-1-poros%40redhat.com
