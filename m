Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725322;
	b=Y8uOSCUTP6yv4lLWIAgYqobJB8A4yhOX5gpRgFXmP8uZovqvM5GG0ERMf3WhhrqgFVJ4
	 XucNrxGyKhIDkUF6XksLmeRmYivArMquY2iRgu8PHvndrVjFlsxXNPdUi1+kh9zXOtloU
	 L2MR5HbLuQH21nPE70DR1Y510/uYsm+qrjHHkgXR8VRIRNwybhr2wIeIj6UlAb5iDSpeA
	 JtV9gZWaLTerJTRz5m5hBcL3WWuU5yeQUYgaOxWFC1e/mqprP2yAXUUNUujj+QG2+r1Yv
	 XM1JrwWQI65zl1lgkz2MZk0/etGyL5Y051prciMS3gZmyWGRwrXKyQHKeR1gEEIRMug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725322;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=okUnuI/n5hG9zCVCVuHtVn7d1ZBIH7ulO6ywVE2928g=;
	b=o/ALwl330o/1VhR4ZrvU7ESIxrEwByvq0p2CP0OlciykbHaneqbslv8ywLdV/mh08nHE
	 6B8b/P/hi1UU+1SJxkNQFLcPIywckaf2Xtslb5aXciu9yob/x3MOOdJa9r7KEpHBkNeZl
	 6H67kBLeBbvZd3eU+F9ujkOVH+pn21tZzPVvMRYiSfbishrsERJEDx9gmlX5AzDYmuUDI
	 cM3Klv6bxJNvzFIKqPOvP2no91m7zj7IoIX+uQwqEUDbwyk0uzBF0JRqRcbmDv92YZi3i
	 kHth6/EEuxX+X7jmh+QTyLezTqTGTNcffP2eS8HXdS8nUCpTKGDI8x6OqXgr54yivkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avl6gvqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9033606A334
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 10:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avl6gvqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7727D1F00A04;
	Tue,  8 Dec 2026 10:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725322;
	bh=okUnuI/n5hG9zCVCVuHtVn7d1ZBIH7ulO6ywVE2928g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=avl6gvqIxUcx5j18Z0hytxOTOOZqv397b+sHSghBlpTv72eD2f0NHkngvt9RvIOg7
	 O0f1/3XGjKXcgy8h50n2dy5BUy9jQ3qsOEwE73bejw0j6tKx4rWBJ362j5Ds4EVtZw
	 GZ3GRd7pA43FJbqbxgCUoBa4HgMHU7PfUyDclGnj9S1CFXxMvpxOR5WbNQAzbPH+Ma
	 m99pff02Y1KHs52UClWWKTS54knImazvgLWBMNmnWdF1z0Goq/Ot47akuh7M3m9s8v
	 YiH4Nns7yeQNoKNrk1DFGZHXm09WxJsODkbJQcmQh5PK36FoODGmYEUS8iYpdxYCRp
	 Ky0NOh2EDenCw==
Message-ID: <sashiko-outbox-256169@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 04/10] ice: restore the default XPS map after a
 netdev TC change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261207102028.1027184-5-poros@redhat.com>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-5-poros@redhat.com>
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
Date: Tue, 08 Dec 2026 10:22:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: unprotected vsi->tx_rings access in
  ice_vsi_cfg_netdev_tc()
--

commit 776f7a3c0e45fc0204f8b10abb01e71d025a43f2
Author: Petr Oros <poros@redhat.com>

ice: restore the default XPS map after a netdev TC change

This commit clears ICE_TX_XPS_INIT_DONE on each Tx ring in
ice_vsi_cfg_netdev_tc() and moves the ice_vsi_cfg_netdev_tc() call in
ice_vsi_open() before ice_vsi_cfg_lan() so the default XPS map is not wiped
right after being configured.

> diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ether=
net/intel/ice/ice_lib.c
> index 910951a179502..c54b87e2ce470 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lib.c
> +++ b/drivers/net/ethernet/intel/ice/ice_lib.c
> @@ -3267,6 +3267,12 @@ void ice_vsi_cfg_netdev_tc(struct ice_vsi *vsi, u8=
 ena_tc)
>  	if (vsi->type =3D=3D ICE_VSI_CHNL)
>  		return;
> =20
> +	if (vsi->tx_rings)
> +		ice_for_each_txq(vsi, i)
> +			if (vsi->tx_rings[i])
> +				clear_bit(ICE_TX_XPS_INIT_DONE,
> +					  vsi->tx_rings[i]->xps_state);

[Severity: Medium]
Can this race with ice_vsi_rebuild() freeing vsi->tx_rings?

During a PF reset, ice_rebuild() calls ice_rebuild_channels() after
ice_vsi_rebuild_by_type() has dropped vsi->xdp_state_lock and rtnl_lock.
ice_rebuild_channels() then reaches ice_vsi_cfg_netdev_tc() without holding
vsi->xdp_state_lock, rtnl_lock, pf->tc_mutex, or rcu_read_lock().

With ADQ active, a concurrent mqprio qdisc delete or replace can enter
ice_setup_tc_mqprio_qdisc() -> ice_vsi_rebuild(), which does not check
ice_is_reset_in_progress() and frees vsi->tx_rings synchronously:

CPU0                                CPU1
ice_rebuild()                       ice_setup_tc_mqprio_qdisc()
  ice_rebuild_channels()              ice_vsi_rebuild()
    ice_vsi_cfg_tc()                    mutex_lock(&vsi->xdp_state_lock)
      ice_vsi_cfg_netdev_tc()           ice_vsi_decfg()
        if (vsi->tx_rings)                ice_vsi_clear_rings()
                                          ice_vsi_free_arrays()
                                            devm_kfree(dev, vsi->tx_rings)
                                            vsi->tx_rings =3D NULL
        vsi->tx_rings[i]  <-- use-after-free

This can cause a use-after-free read or NULL pointer dereference of
vsi->tx_rings, or a use-after-free clear_bit() write to a ring freed by
kfree_rcu() in ice_vsi_clear_rings().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207102028.1027=
184-1-poros@redhat.com?part=3D4
