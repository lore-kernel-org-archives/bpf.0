Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768567;
	b=4saNFso0AMNEZEPZMn3DfYix1g0Qk/efo6nt4XKYQ75lO+8V2KYzYoqTupPuOJYYXf+g
	 hN92MYyEoDdGkvRsug1BjQmN5oXdqEdemwCmVTGIDD/TAVlSGgRTAdlDyZRJTO4K6CtXG
	 jT3QRxogd9wyq4kbovr+1Uxe6CxaHzoVXx7ciiw+RO1CMMX67D/IsLYP+RPbsbyaqj7kq
	 qYBKoEpVde5HNkQno3BbnKi/StJshMOvpXsOCI8kZsAK2GZeKY4foK3kG17OWukbmCmiR
	 R73Nly+nZQFJniHJwKbvrkH3TzZLx3BgDXA/EzAgkb09La6WFDi21RBrrZ4IoXA7tww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768567;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0a9idCTVOg7K5jCXyusgZbyvRzKZVqWbT3AaQFE0gPY=;
	b=J1QVq+Wa7UvkKpvhET4FlCubtqlIoWMQ5um76AaT9Ly3iE63Q87rM33T6Iai0zg1e5gF
	 cjT/SfszJtl2ZHVTks77bBodEtCuZJzmM5aVjkNNA3t+Np4dqWQ988Mddclz/gbzx9CaZ
	 hQGp5+hF/eQNr5Vbs/1YSVzFG9bPJMFBunMM7wYQjodY6WeYShrCiedbmCq9jpheIXanD
	 IJuOmTU4vrNjaPGKRj64aichhQpzVdMEYZN5G9t+z3ovAk/KuFM6VMHigQsdklykH+ki/
	 1ikVG6LXxr/tQLhjpt9RqWmp7sPzGy10FpASwJo8BST+AqkHCxDrhEzTlbp+RsobjbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVwx6jCE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B446606A339;
	Tue,  8 Dec 2026 22:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVwx6jCE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102071F00936;
	Tue,  8 Dec 2026 22:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768567;
	bh=0a9idCTVOg7K5jCXyusgZbyvRzKZVqWbT3AaQFE0gPY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dVwx6jCEXLa0Kk3Z9t5GEMdo04g5g7PTq8PFlNbI+SiiSPxQ0JZJ7VpKwRDjkbrU6
	 gcXZ7yqblD2/IfjorX8s/vDNtU/CCYFI7GPtsOw+2yDiPqb4wqjf5GJcoc5X6zhYDT
	 yrVojVhnT/TbVEm6c6lC2CZjLSugX0Y7VUiYZzP+iVU9nnLve8Xn6oheKoQrW4kMlg
	 ftBUvfv49bJRw134cuDfJwC/nGOygVXOvOUBdaokHEjT3a/lA33pdjj1EILXgITs8G
	 wQlal94lPqmAOBXUn+tSljlYra9asL5/e8GqFBkY5yUVdyK+TYhxEYvdZg/TGrqNav
	 mexrh/UsZZbHg==
Subject: Re: [PATCH net v2 09/10] ice: program multicast magic wake before
 tearing down the main VSI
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
Date: Tue, 08 Dec 2026 22:22:45 +0000
Message-ID: <179676856564.3148.17705932843715031405@kernel.org>
In-Reply-To: <20261207102028.1027184-10-poros@redhat.com>
References: <20261207102028.1027184-10-poros@redhat.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch moves ice_setup_mc_magic_wake() in ice_remove()
  (drivers/net/ethernet/intel/ice/ice_main.c:5397) so it runs before…

--

ice: program multicast magic wake before tearing down the main VSI

This patch moves ice_setup_mc_magic_wake() in ice_remove() so it runs
before the devlink teardown, ice_unload() and ice_deinit(). After commit
5b246e533d01 the call ran after pf->vsi had been freed and returned early.
The goal is to send the Manage MAC Write command again, using the current
netdev address.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index bbc20f362c440..0d5ab4b9768c1 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -5394,6 +5394,8 @@ static void ice_remove(struct pci_dev *pdev)
>  	if (!ice_is_safe_mode(pf))
>  		ice_remove_arfs(pf);
>  
> +	ice_setup_mc_magic_wake(pf);
> +

[Severity: Medium]
In its new position, ice_setup_mc_magic_wake() runs while the netdev is
still registered and before ice_deinit() sets ICE_DOWN. Can a later
ndo_set_mac_address call undo the WoL setup that was just sent?

Before 5b246e533d01, ICE_DOWN was already set at this point, so
ice_set_mac_address() returned -EBUSY. Now the only guard is this:

ice_set_mac_address() {
    ...
	if (test_bit(ICE_DOWN, pf->state) ||
	    ice_is_reset_in_progress(pf->state)) {
		...
		return -EBUSY;
	}
    ...
	flags = ICE_AQC_MAN_MAC_UPDATE_LAA_WOL;
	err = ice_aq_manage_mac_write(hw, mac, flags, NULL);
    ...
}

Neither condition is true between this call and ice_deinit().

This does not seem to need a userspace race. Take an ice port that is a
bonding slave and whose dev_addr differs from its permanent address. On
remove or shutdown, this path runs:

ice_remove()
  ice_setup_mc_magic_wake()
    ice_aq_manage_mac_write(MC_MAG_EN | UPDATE_LAA_WOL | WOL_LAA_PFR_KEEP)
  ice_unload()
    ice_unregister_netdev()
      unregister_netdev()
        NETDEV_UNREGISTER
          bond_slave_netdev_event()
            __bond_release_one()
              dev_set_mac_address(slave_dev, &ss, NULL)
                ice_set_mac_address()
                  ice_aq_manage_mac_write(UPDATE_LAA_WOL only)

Suppose the firmware applies the flags of each Manage MAC Write exactly as
given. Would this second write then clear multicast magic wake and
WOL_LAA_PFR_KEEP? The PFR in ice_deinit_dev() would then drop the setup,
which is the failure this patch is meant to fix.

Any CAP_NET_ADMIN user changing the MAC during unbind opens the same
window.

There are two smaller windows here as well. This copy in
ice_setup_mc_magic_wake() runs while the netdev is still registered, and
it holds neither rtnl nor netif_addr_lock_bh():

	if (vsi->netdev)
		ether_addr_copy(mac_addr, vsi->netdev->dev_addr);

Can it race with a concurrent MAC change?

Also, pf->wol_ena is read here and then read again later in
ice_set_wake(). Can ice_set_wol() change it between those two reads? That
would leave the PFPM_APM and PFPM_WUFC settings out of step with the
firmware MC magic and LAA setup. Before this patch, both reads happened
after unregister_netdev().

The commit message says the call is placed "as it was done before that
commit". Since ICE_DOWN is no longer set at this point, does something
else need to block MAC and WoL changes between here and ice_deinit()?

>  	devl_lock(priv_to_devlink(pf));
>  	ice_dealloc_all_dynamic_ports(pf);
>  	ice_deinit_devlink(pf);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207102028.1027184-1-poros%40redhat.com
