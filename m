Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913216;
	b=OSfHLxDdMc7LSik0stQN9keLA6EQxAeMycxNi46nXRDq2Vo+APQh0lccwzYVxHAyvgKx
	 +51DEQbAgq3esEeRdA6CQ/D9GTjumZ/U4FPui05/34Lg9kl4HfsDxrQul/FrqtEzWVRpD
	 oq58XXYAKtTMT394lFxN8iqm0mgCUTmdVcAqqb7Floezgi0Z4DgSsdNNoFOiB5JhICNzD
	 LxoGy7aaLQFrkg0EAWXuluKF5+0H7zOSXoNc+ng0Xf5sanq1QXApu6K55yDC6le8FyaGz
	 ODCiliWtQAz28Hy90C/nkM/LKuMgniZ3+cMpWhcja9uhB2CbXseLmLus0BBU4T0NC8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+u4xYcirJfyr2cJJegupfNLFFBP964HvgdcGKscfl6g=;
	b=ehlI13F1/wLGD1CuzXG6SVKMoVgIau+ZqtrIOwAalRjOXBcZz+BlOCB4lJNJuJFhngN2
	 sEeZ+Lz/dwzpinMRGKHlY7w5iqbbYn0qoMDr/Pr5266FaRcyOIVUFCnuPsy7y2oon86B4
	 6ipFnRNuNClTGwzHyRAbIhgMBD+8qtjm20bGIFdcDdnEc5NobNf2ju64si+nMB2UKwV9s
	 WIFVqHzv3NMebujrtfwwa9+1QCFDMQu5ss+D1czf38HODhOWR3Z2B0QeajLNi71ibrlrz
	 qHfJDo9Na2tcvY6MOt8WTV2UZgT2hJ/IN8afi+OKbgzxyrTNpq/cZc1jVLy8xIxrckw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5HM4bmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBE1606A32D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 14:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5HM4bmR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE99F1F0092B;
	Thu, 10 Dec 2026 14:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913215;
	bh=+u4xYcirJfyr2cJJegupfNLFFBP964HvgdcGKscfl6g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P5HM4bmRn3qID1ZY5nImnZ815Q/VILG7TzG7xKaXRtoErTpp/J4I1Pf0WAYGVFDap
	 Ub3WGv2isBop4q7T1taYeJSkc9CxZhruRmPao/4hFyzqwG1CCESZZSy6VCe3kRh3dt
	 DL1/stBkyQmLO+tXbBIyxbfwwgfdxSBSWRfnbyfAhjmlZ7XYPvn/SF7rtvA3+/gM8c
	 wIYyeEp++imU/PpyBel0O7cmklTMOHqOswok4A7/accGiojlaxoUcnqBQawS93pEj0
	 DYQQsLVIHIMLXql1ktH3LNBVVO5n4qM3rWs3bh0cWRcTR5W4Rj6p84Lv8kXNb0FnqF
	 PujQ0rJ5Obp3Q==
Message-ID: <sashiko-outbox-261298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 09/10] ice: program multicast magic wake before
 tearing down the main VSI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261209143152.1367868-10-poros@redhat.com>
References: <20261209143152.1367868-1-poros@redhat.com>
 <20261209143152.1367868-10-poros@redhat.com>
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
Date: Thu, 10 Dec 2026 14:33:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: ice_setup_mc_magic_wake() before ice_unload() races with
  MAC and WoL
--

commit d816711f38bddc61499fcf5c2604682ade37a725
Author: Petr Oros <poros@redhat.com>

ice: program multicast magic wake before tearing down the main VSI

This commit moves the ice_setup_mc_magic_wake() call in ice_remove()
earlier so it runs before ice_deinit() frees pf->vsi.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index ea2bac7df4ac7..c698d8bfa79f1 100644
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
Can calling ice_setup_mc_magic_wake() before ice_unload() let netdev
teardown or concurrent userspace callbacks overwrite the firmware WoL
configuration?

At this point vsi->netdev is still registered and ICE_DOWN is clear.
When ice_unload() -> ice_unregister_netdev() fires NETDEV_UNREGISTER,
a bonded slave with a non-permanent MAC calls ice_set_mac_address()
via bond_slave_netdev_event() -> __bond_release_one().

Because ICE_DOWN is not set yet, ice_set_mac_address() sends
ice_aq_manage_mac_write() with only ICE_AQC_MAN_MAC_UPDATE_LAA_WOL.
That clears ICE_AQC_MAN_MAC_WR_MC_MAG_EN and
ICE_AQC_MAN_MAC_WR_WOL_LAA_PFR_KEEP before the PF reset.

While vsi->netdev remains registered, ice_setup_mc_magic_wake() also
copies vsi->netdev->dev_addr without rtnl_lock() or
netif_addr_lock_bh(), racing with concurrent ice_set_mac_address():

CPU0                              CPU1
ice_remove()
  ice_setup_mc_magic_wake()
    ether_addr_copy(...dev_addr)  ice_set_mac_address()
                                    netif_addr_lock_bh(netdev)
                                    eth_hw_addr_set(...)  <-- data race
                                    netif_addr_unlock_bh(netdev)
                                    ice_aq_manage_mac_write()
                                      <-- overwrites WoL flags
  ice_unload()
    ice_unregister_netdev()

This can read a torn MAC address and lets the concurrent Manage MAC
Write clobber the firmware WoL flags.

Similarly, a concurrent ice_set_wol() can toggle pf->wol_ena between
ice_setup_mc_magic_wake() and ice_unregister_netdev(), leaving firmware
multicast magic wake out of sync with ice_set_wake() and ice_shutdown().

Calling ice_setup_mc_magic_wake() after ice_unregister_netdev()
completes and before ice_decfg_netdev() frees vsi->netdev would avoid
both the NETDEV_UNREGISTER overwrite and the concurrent netdev/ethtool
races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143152.1367=
868-1-poros@redhat.com?part=3D9
