Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725324;
	b=t5dendn2QrRzFzf3/TIIUlA8Vns6LrOPPmtefWyJls0uCC8tkMDRIyZLBM1eEEpR9KcK
	 zQ1ytsc3d/AiDj0mG4lmDve3hx3SP1VLg+UZ9CTXfxrPrjQkoPQVNuzfJjHNrFTQKBdyJ
	 ZObSn8FnxtfKMhG4hvQ5mS/6b7+zSkR+TJ4xPHxUngFdtgoHdzvSo8WU5GFoOO+mrBt6C
	 7FrKFzPgQSAsoepWO3ewceprbjT72abml/IXpVXgtSLhY8uLZUmuCiYOHS3dvEMmmYPBG
	 /bAqVeu5G85K3U+0F2evFhW3AOhBIPa+0dWmP+2PVMANKsCkK6y2G+4K+JoLifCy9zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e7gO2oyKg/bgQMWqMeuguTECfCDco2ZG6sWXe6eK7RY=;
	b=GdtSXlEve2CDwmSIju3YCzrV5pup3cCFVmTe6LgO0vdctLKn1m1MfdYwbyLWM7OK/Uyo
	 IuU77YnxhL13ExAUGwm2pD+7/hwCijnlrIh/QhiSAgrw0W03vOzSfuN/yA16biIRymzie
	 9goAgdIx/4u7pPeN78mBv48tm1z4PvvW4flefzWTs4+ST6nazUr6dbzUOhVM92iaz/W7N
	 91MDO3xdcZ+A1jUxk96HDSp8hFODmp7p7jLqZ+jbFJWvqVhDx9Qdfn0E7/NZ2wo0R2/QG
	 XHHlaGotj/kzF+C++ADu+5+aEasAZjqQDSLXyoh7EEPg957BbgxalfBDuxuYQpguftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2OoUz1C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6455606A330
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 10:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2OoUz1C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8D661F0092B;
	Tue,  8 Dec 2026 10:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725323;
	bh=e7gO2oyKg/bgQMWqMeuguTECfCDco2ZG6sWXe6eK7RY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A2OoUz1CVtsH3Rnob0LynJcZC4ODV8oaRo7i6+9INLpLdXWW9NFcsQm0c5mfmmMCY
	 Oocx/r2zspF4D7/giCwT7nhATZDNlsl+osp3J+ozWzldH8Mi/EWcceC6PIlQKLhM0N
	 9hRJFpiKk/aL7ZvoJoJy4pF0l11qqQPp3YVpdHI2Wn0ovPfLuT+htpB5HGUIddFRkN
	 mgfhPt9XYbkj8eRviySRt6zJ5hWDQk0j2zP5hYoXDWBG4jOesqQkvSqb6Wr0ZdiWyk
	 1Gr91jDYcjMUC37+ZFeI0VNvLGYr0TLDQHAGfE/8m5YIkuJ5WQAieXFEktsX4rwPQL
	 eYP6fmYIucJzg==
Message-ID: <sashiko-outbox-256174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 09/10] ice: program multicast magic wake before
 tearing down the main VSI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261207102028.1027184-10-poros@redhat.com>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-10-poros@redhat.com>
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
Date: Tue, 08 Dec 2026 10:22:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: ice_setup_mc_magic_wake() before ice_unload() races with
  MAC and WoL
--

commit b7b70997d470305d03eee2b390e1dc110c96347f
Author: Petr Oros <poros@redhat.com>

ice: program multicast magic wake before tearing down the main VSI

This commit moves the call to ice_setup_mc_magic_wake() in ice_remove()
earlier, before devlink teardown, ice_unload(), and ice_deinit(), so the
main VSI and its netdev are still present when programming multicast
magic packet wake.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index bbc20f362c440..0d5ab4b9768c1 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -5394,6 +5394,8 @@ static void ice_remove(struct pci_dev *pdev)
>  	if (!ice_is_safe_mode(pf))
>  		ice_remove_arfs(pf);
> =20
> +	ice_setup_mc_magic_wake(pf);
> +
>  	devl_lock(priv_to_devlink(pf));
>  	ice_dealloc_all_dynamic_ports(pf);
>  	ice_deinit_devlink(pf);

[Severity: Medium]
Can calling ice_setup_mc_magic_wake() before ice_unload() allow
ice_set_mac_address() to overwrite the firmware WoL flags?

During ice_unload() -> ice_unregister_netdev(), NETDEV_UNREGISTER runs
while ICE_DOWN is still clear.  On a bonded interface with a non-permanent
MAC, __bond_release_one() restores the permanent MAC via
ice_set_mac_address().

Because ICE_DOWN is clear, ice_set_mac_address() sends
ice_aq_manage_mac_write() with only ICE_AQC_MAN_MAC_UPDATE_LAA_WOL,
clearing ICE_AQC_MAN_MAC_WR_MC_MAG_EN and
ICE_AQC_MAN_MAC_WR_WOL_LAA_PFR_KEEP.

While vsi->netdev is still registered, ice_setup_mc_magic_wake() also
reads vsi->netdev->dev_addr without rtnl_lock() or netif_addr_lock_bh(),
which is a data race with eth_hw_addr_set() in ice_set_mac_address() and
can read a torn MAC address or lose wake flags to a concurrent MAC change.

Similarly, checking pf->wol_ena before ice_unregister_netdev() while
ice_set_wake() reads it afterward races with ice_set_wol(), leaving
firmware wake state out of sync with PFPM_APM and PFPM_WUFC.

Calling ice_setup_mc_magic_wake() after ice_unregister_netdev() completes
and before ice_decfg_netdev() frees vsi->netdev would avoid both the
NETDEV_UNREGISTER overwrite and the concurrent netdev and ethtool races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207102028.1027=
184-1-poros@redhat.com?part=3D9
