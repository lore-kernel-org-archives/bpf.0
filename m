Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725322;
	b=q/Ib8b4kd0jg71onVTArMlY5uYVu+GA0vYPi2m/3kNuuGWf49vzi3xXw/g0eTIoYJi2b
	 Y5BZi/XmWyAxmfKPQzQ4OY+6oJFs82qaKftsQSD2tMiHoeFj8O8oBJFJau2UrIT4huhkX
	 eQcDec6iR2RC1tzZOrPf/36/v2+bGiTqNVsTFKYCCuplq4CXlIQVyV5lieJcS2R2Vkuhv
	 Pi+GbohDUAsiXu6RfNVXfe6Hy6CUZpzP1iKDoA8Rl4QJQZB95U9/bwzlat30UYQGrmrUq
	 +M5uJBPKnsVvVtly0Uuu8WRiT/D0/T7BHIdhW8K0LkDrxo+QuhfEsL4rterCAP+Bbjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725322;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iuG5oHPx6DhFoQK+XdJJsh1Ps5UqwXqPuFUFbAhbgsc=;
	b=pTODwGDBgpaBGS7FfSIl+TF/CSjY955UKZPXOm+cCMeb6+6lyPUnDWz9mgkD3cM3iuyi
	 gLMSc4dqpKv+P0vLxZxk+XPzBjF8qeJ4YHT9CflXrJBvYNW0/6uABKAZeuRR471m/Ix2D
	 EA/mfqGBhL2v+vJ81AFrmGpcC7kxGtd0p7H/j+IzkQvSl4OGl9PkEvRgBgksHy+zGZFYT
	 jzMrR/SicYAoqddgDtGyYuwnfWmM+J5oeogIMQGk0ZLd/7rYqjuZ3wFmVbSzctzBmMAhA
	 Qw5668ipOpkgViEt4CfLs8nt+9SATB3D9W54+N7wRM5u0ujJJn+NgFk7WCDafZBcTlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE+cLupF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20980606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 10:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE+cLupF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D492D1F00936;
	Tue,  8 Dec 2026 10:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725322;
	bh=iuG5oHPx6DhFoQK+XdJJsh1Ps5UqwXqPuFUFbAhbgsc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iE+cLupFHL2bQd/H7mgg5WS2n+VkdC+457JQc2LfZAZ7fKsJTF1u4VG6OWpXlYohu
	 SplI8MrKh0H6IoRS2wlXouT64F+addEQ+xftVnrmyumM1ta9IL0sC3I3U5AOkXvgPC
	 fTMb7wY4TyjEoMTj5n5m0IaRt9ADqrZFJ2XxHMPwmajxSZLEzHYWqF/UFslDCPhxua
	 b86o1xOLe4EXpcXBw5F3b1Il+TuQMZaSvV43ZEwbTcsYvW4D20UgNE4yD1I1AeHcgK
	 7xNxTxIL+/SQKRZCvn86xe3Ea+z8Fx//8l+C4L86ll/wS2MlPTzYzdsnhXke/mG4yA
	 KegDhZ0icBHlA==
Message-ID: <sashiko-outbox-256166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 01/10] ice: replay UDP tunnel ports after a core
 or global reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261207102028.1027184-2-poros@redhat.com>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-2-poros@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:22:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ice: udp_tunnel_nic_reset_ntf() runs too late in ice_rebuild()
- [Medium] ice: missing ice_is_safe_mode() check before
  udp_tunnel_nic_reset_ntf()
- [Medium] ice: call udp_tunnel_nic_reset_ntf() without rtnl_lock() in
  ice_rebuild()
--

commit 7e1cda5798cb9d63b2de43803d6cbe92ac65c5ab
Author: Petr Oros <poros@redhat.com>

ice: replay UDP tunnel ports after a core or global reset

This commit calls udp_tunnel_nic_reset_ntf() in ice_rebuild() for non-PF
resets so offloaded VXLAN and GENEVE ports are reprogrammed after the DDP
package is reloaded.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 9644b25e79355..b32b532ec3017 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7799,8 +7799,11 @@ static void ice_rebuild(struct ice_pf *pf, enum ic=
e_reset_req reset_type)
>  		ice_rebuild_arfs(pf);
>  	}
> =20
> -	if (vsi && vsi->netdev)
> +	if (vsi && vsi->netdev) {
>  		netif_device_attach(vsi->netdev);
> +		if (reset_type !=3D ICE_RESET_PFR)
> +			udp_tunnel_nic_reset_ntf(vsi->netdev);
> +	}

[Severity: High]
Is udp_tunnel_nic_reset_ntf() called too late in ice_rebuild()?

Earlier in ice_rebuild(), ice_load_pkg(NULL, pf) clears hw->tnl via
ice_init_pkg_hints().  ice_vsi_rebuild_by_type() then replays advanced
switch rules via ice_replay_vsi() -> ice_add_adv_rule() ->
ice_fill_adv_packet_tun().

If any VXLAN or GENEVE rule is present, ice_fill_adv_packet_tun() sees no
open tunnel port and returns -EIO, aborting ice_rebuild() and leaving the
interface down until driver reload.

In addition, ice_fdir_replay_fltrs() -> ice_fdir_write_all_fltr() silently
skips tunneled Flow Director filters while hw->tnl is empty, and
ice_ena_vsi() enables the PF VSI before boost TCAM entries are restored.

Replaying tunnel ports before ice_vsi_rebuild_by_type() once control queues
and the DDP package are ready would avoid these ordering problems.

[Severity: Medium]
Should this check !ice_is_safe_mode(pf) before calling
udp_tunnel_nic_reset_ntf()?

If ice_load_pkg(NULL, pf) fails during a non-PF rebuild, it clears
ICE_FLAG_ADV_FEATURES to enter Safe Mode and returns without aborting
ice_rebuild().  Because the PF originally probed in normal mode,
vsi->netdev->udp_tunnel_nic is still non-NULL.

Calling udp_tunnel_nic_reset_ntf() then runs ice_udp_tunnel_set_port() ->
ice_create_tunnel() -> ice_update_pkg() in Safe Mode, causing spurious -EIO
errors or sending boost TCAM updates from a rejected package against another
PF's active DDP package.

[Severity: Medium]
Can calling udp_tunnel_nic_reset_ntf() without rtnl_lock() trigger a
use-after-free on dev->udp_tunnel_nic?

Commit 1ead7501094c ("udp_tunnel: remove rtnl_lock dependency") added
utn->lock for table updates, but rtnl_lock() still protects the lifetime of
dev->udp_tunnel_nic and udp_tunnel_nic_ops.  ice_rebuild() runs from
ice_service_task() without rtnl_lock(), so it can race with teardown:

CPU0 (ice_service_task)           CPU1 (rmmod udp_tunnel / ice_unload)
ice_rebuild()                     udp_tunnel_nic_unregister()
                                    /* holds rtnl_lock() */
                                    udp_tunnel_nic_unlock(dev)
  __udp_tunnel_nic_reset_ntf()
    utn =3D dev->udp_tunnel_nic
                                    cancel_delayed_work_sync(&utn->work)
                                    udp_tunnel_nic_free(utn)
                                    dev->udp_tunnel_nic =3D NULL
    mutex_lock(&utn->lock)  <-- use-after-free

Without rtnl_lock(), udp_tunnel_nic_reset_ntf() also races with
udp_tunnel_nic_cleanup_module() clearing udp_tunnel_nic_ops on module
unload, which can dereference NULL or jump into unmapped module memory.

Wrapping udp_tunnel_nic_reset_ntf() with rtnl_lock()/rtnl_unlock() avoids
both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207102028.1027=
184-1-poros@redhat.com?part=3D1
