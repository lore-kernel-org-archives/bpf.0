Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913215;
	b=AzCOiQ8X2K07LSgBD8FayHzGnPt9o5e8DVKQXfvP+sDworBcsZfAX57CNBLUMSc6z48Y
	 o1gR/s8ZPbLOhhBPZaRnUtGhX69OyeNvDW/XTs6/W/+c7vWVTYwYHbX8Anr3vyDRKvlVq
	 yxK4kySQR501JD3Y1JONFSgw4fmmIa43RUSNNl/KgROy/zTnPua7/UoXDeQ5bSxgHWSYe
	 D7bXZSG1SqJBuKfhBzN4JEXM3lTfTD48RKv0MmtHcy/avkzBAzabWiRpLBEAn1YTLdU5f
	 DBpEkAhC+7q3Zm73biy6E5s0UMqiB4Vw1810JPBxJ+waHKSV9Thu1+gt3V3kunyii6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913215;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KBdYCxzrcUoLPGu09QSsK/++trVPhgHpvGZnfbnZpRk=;
	b=zz6zvFK5oChVtYnXNtKTqQBrZutPlujt/1HHWkcYzrwHWhRY8k0t6XGVpHjzlRbYefIs
	 mRQ/oIw3JnFuVws4tedVZiN/Frj8m7QVcgQeMLt872dcq66qcQLvOczSOQZAHdjBQlrdr
	 P6hFA7M/BOJ+tzsksEwcPjhxgJdBzIQp6VbU17GyeMnWX7eunOmSfUHLAZmSRNppjgMVb
	 BoAIhvHlC6rZOdnIIu30KiRPqSAuNcn2tYF22qTdkw8k0JcRKKTVOaWZWo+XZl42KIxC2
	 nfB8EgqY8WhPIzwomzjj960uw91BGpbui63TsNmbrd7aCJ5dHfD6cr/t/BYcnI1D+gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4WQJcuc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE24606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 14:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4WQJcuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EE1D1F00A04;
	Thu, 10 Dec 2026 14:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913215;
	bh=KBdYCxzrcUoLPGu09QSsK/++trVPhgHpvGZnfbnZpRk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R4WQJcucj1CV3vjUgdg34pGRkKvgFvOKkztXYzT8BdknFdKG+B+qmcPa+VFfa8pbt
	 DgXx7HDKQhyMeWvgvbODSVpV1gDo6t+xOvYM+bEzpPcaAqgZBGgUmzUt7OCpfGUTfp
	 4xFoqbBqmxY+LdI1wyngI/JocbEEM2CnWfgH5EFu7CRHRqr3EsH/tY+vNF+bhHrJbk
	 iIFPchX6jUatkBumFduCTKD9676tGE/j7VQA59QRarkw0yAT3NRI2vRh9Tcm8iNM+P
	 V4b8F2vS4hS0zmZxpOwLamsD66nirJSdjeSEChouGdWTtnhOfbqGAaA5pq+UE5Ja6z
	 8y5oWp2pmguKQ==
Message-ID: <sashiko-outbox-261290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 01/10] ice: replay UDP tunnel ports after a core
 or global reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261209143152.1367868-2-poros@redhat.com>
References: <20261209143152.1367868-1-poros@redhat.com>
 <20261209143152.1367868-2-poros@redhat.com>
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
Date: Thu, 10 Dec 2026 14:33:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ice: udp_tunnel_nic_reset_ntf() runs too late in ice_rebuild()
- [Medium] ice: use-after-free of vsi->netdev in ice_rebuild() racing
  with ice_unload()
- [Medium] ice: rtnl_lock() in ice_rebuild() deadlocks with
  ice_dcbnl_devreset()
--

commit c6c0ecfa6e50a7e39b366e6d2d7e6d15910f6c47
Author: Petr Oros <poros@redhat.com>

ice: replay UDP tunnel ports after a core or global reset

This commit calls udp_tunnel_nic_reset_ntf() under rtnl_lock() in
ice_rebuild() for non-PFR resets when not in Safe Mode, so offloaded
VXLAN and GENEVE ports are reprogrammed after the DDP package is
reloaded.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 9644b25e79355..536251abb84e0 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7802,6 +7802,19 @@ static void ice_rebuild(struct ice_pf *pf, enum ic=
e_reset_req reset_type)
>  	if (vsi && vsi->netdev)
>  		netif_device_attach(vsi->netdev);
> =20
> +	if (vsi && reset_type !=3D ICE_RESET_PFR && !ice_is_safe_mode(pf)) {
> +		struct net_device *netdev;
> +
> +		/* The netdev can be unregistered while this waits for RTNL,
> +		 * so look it up only once the lock is held.
> +		 */
> +		rtnl_lock();
> +		netdev =3D vsi->netdev;
> +		if (netdev)
> +			udp_tunnel_nic_reset_ntf(netdev);
> +		rtnl_unlock();
> +	}

[Severity: High]
Does calling udp_tunnel_nic_reset_ntf() here run too late in
ice_rebuild()?

On a non-PFR reset, ice_load_pkg() clears hw->tnl before
ice_vsi_rebuild_by_type(pf, ICE_VSI_PF).  With any VXLAN or GENEVE
switch rule present, ice_replay_vsi() -> ice_fill_adv_packet_tun()
returns -EIO and aborts ice_rebuild() before reaching this call.

ice_fdir_replay_fltrs() also skips ICE_FD_HW_SEG_TUN while hw->tnl is
empty, leaving tunneled Flow Director rules missing in hardware until
later deletion tries to remove them.  Enabling Rx before restoring
boost TCAM entries also opens a window without inner-header RSS.

Replaying UDP tunnel ports before ice_vsi_rebuild_by_type(pf,
ICE_VSI_PF), once control queues and the DDP package are ready, would
avoid these failures.

[Severity: Medium]
Can reading vsi->netdev under rtnl_lock() still hit a use-after-free
when racing with ice_unload()?

ice_devlink_reinit_down() calls ice_unload() before ice_deinit_dev()
stops ice_service_task.  ice_unregister_netdev() drops rtnl_lock() with
vsi->netdev still set, and ice_decfg_netdev() then calls free_netdev()
without RTNL before clearing vsi->netdev:

CPU0 (ice_service_task)           CPU1 (devlink reload)
ice_rebuild()                     ice_devlink_reinit_down()
                                    ice_unload()
                                      ice_unregister_netdev()
  rtnl_lock()  /* waits */              unregister_netdev()
                                          ...
                                          rtnl_unlock()
  /* acquires rtnl_lock */            ice_decfg_netdev()
  netdev =3D vsi->netdev                  free_netdev(vsi->netdev)
  udp_tunnel_nic_reset_ntf(...)
    dev->udp_tunnel_nic_info  <-- use-after-free
                                        vsi->netdev =3D NULL

Once unregister_netdev() sets reg_state to NETREG_UNREGISTERED,
free_netdev() frees the net_device without taking RTNL, so
__udp_tunnel_nic_reset_ntf() can dereference freed memory.

[Severity: Medium]
Can taking rtnl_lock() unconditionally in ice_rebuild() deadlock with
ice_dcbnl_devreset()?

ice_reset_subtask() clears the reset-in-progress bits only after
ice_rebuild() returns.  RTM_SETDCB handlers run under rtnl_lock() even
when the interface is down, and ice_dcbnl_devreset() loops indefinitely
waiting for ice_is_reset_in_progress(pf->state) to clear:

CPU0 (ice_service_task)         CPU1 (RTM_SETDCB)
ice_reset_subtask()             dcb_doit()
  /* ICE_RESET_OICR_RECV set */   rtnl_lock()
  ice_rebuild()                   ice_dcbnl_setets()
    ...                             ice_pf_dcb_cfg()
                                    ice_dcbnl_devreset()
                                      while (ice_is_reset_in_progress())
                                        usleep_range(...)  <-- spins forever
    rtnl_lock()  <-- blocks forever

This deadlocks rtnl_mutex system-wide until reboot, and newly exposes
administratively down interfaces where ice_rebuild() did not previously
take rtnl_lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143152.1367=
868-1-poros@redhat.com?part=3D1
