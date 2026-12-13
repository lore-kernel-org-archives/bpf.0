Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175085;
	b=anjChHv1HZchLs9XgAPhjOohMyGLwL92mOmTyYt1krlBlOZa9MXtRI7upLGAJQUSSwnw
	 ZEyw2mcUWAOeT1rdPdAIPpZI03cB5jZbeub0uLU+NLzNG+LFlOuY8FXL1eLIB8rQaavsE
	 UcA3LXCe6qTtYZ3YnrJ4a3pVeYxOGa/5OzaI9fSJ9Ycu5H7l8vY1PzDmi3s275cLAaVSz
	 gii4er5wOWOAnn5b9KwY3xjy0hOjf+EehD/tnyto1PnEnCNNj39Ni0hrFIHGwE6ZSi54c
	 6VhrE1Hxfp0OSV0RlIcvqQGgogtoE6aBXG6En7vhsPAgD8OqdtTja01GD6s1Y1Gw8tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175085;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=C/ZzHLKTghBazyiNkHXUcpSKq5xx1OFTk7AnyZcihVw=;
	b=VDaO9O5aDV650q32vEgaG8m+RvPewdTwPQvpnbcn7PIuGzDW8OmhZGBF17DKrLoR+Dlu
	 zhMrjAMhiLVvxCUNQJRCZwElI3EMYx66uFXP9HylzS4XLPL7efEqSjWanOVmdyENBwXKP
	 v8uQwKVJEKy/G4J4FyBhH7YQRhSnsUsHOI5jq+r76FA71bQrLkdN49RJioC1z5tlnNQ2D
	 wGpATmC1s1mLfwnWWgfHNpNjBUIAu2JNjabXwS+Cw7lSALvIdov1ri4hWsFbzv5xMOf8X
	 F9CiwcOdARpyA+q8OHZPepzEagJqoO6yvhrlTtgLKKfW+XxMi/dn/TLk0PHeawv7pSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxlYJgC4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586EF606A6B4;
	Sun, 13 Dec 2026 15:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxlYJgC4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EB901F01562;
	Sun, 13 Dec 2026 15:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175085;
	bh=C/ZzHLKTghBazyiNkHXUcpSKq5xx1OFTk7AnyZcihVw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CxlYJgC4B1Q9LV7aLac+yaQPV535WeqM0T0QGR4l3gg9tIukFKyECLBPJ73ZiuPZN
	 Ob3aYY/2uqAAasbyoSvRyENWIjReysgc/WbdWPhnCJi/o4cvdvzKV3/0vt8IfU8ZD1
	 ge/R/Cyemc5kiXf/0hiQm5WqYnwAGqBxnx3dSiDj+YOpuip2oqPXN5QNJdAh+uVAjI
	 i65jSb1+VMEKBIX1qIbTIuqDJgUGX5nPCX+Gh4jPiW2Dx+tAOzrUyjCk1P/WmhdskJ
	 QlqETwcZTI2gE/4UXReaQ/ACDScxd6l9dmUgXcFc8AxFLilfb/J9TncoGszi5SeMv2
	 fwkmLkzOrMqcQ==
Subject: Re: [PATCH net v3 09/10] ice: program multicast magic wake before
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
 ivecera@redhat.com, aleksandr.loktionov@intel.com
Date: Sun, 13 Dec 2026 15:18:02 +0000
Message-ID: <179717508293.3136.13109358955133917705@kernel.org>
In-Reply-To: <20261209143152.1367868-10-poros@redhat.com>
References: <20261209143152.1367868-10-poros@redhat.com>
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

- [Medium] On bonded or teamed ice ports, the WoL setup that this patch
  now programs early in ice_remove() can be overwritten before the PF…

--

ice: program multicast magic wake before tearing down the main VSI

This patch moves the ice_setup_mc_magic_wake() call in ice_remove() so it
runs before the devlink, netdev and VSI teardown. Before the patch it ran
after ice_deinit() had freed pf->vsi, so the Manage MAC Write command was
never sent on shutdown with WoL enabled.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index ea2bac7df4ac7..c698d8bfa79f1 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -5394,6 +5394,8 @@ static void ice_remove(struct pci_dev *pdev)
>  	if (!ice_is_safe_mode(pf))
>  		ice_remove_arfs(pf);
>  
> +	ice_setup_mc_magic_wake(pf);
> +

[Severity: Medium]

On a bonded or teamed port, can the Manage MAC Write sent here be
overwritten before the PF reset?

At this point the netdev is still registered and ICE_DOWN is still
clear. ICE_DOWN is only set later, in ice_deinit():

ice_deinit() {
	set_bit(ICE_SERVICE_DIS, pf->state);
	set_bit(ICE_DOWN, pf->state);
	...
}

If the ice netdev is a bond slave, the ice_unload() call that follows
leads to a MAC restore:

ice_unload()
  ice_unregister_netdev()
    unregister_netdev()
      NETDEV_UNREGISTER
        bond_slave_netdev_event()
          __bond_release_one(bond_dev, slave_dev, false, true)
            dev_set_mac_address(slave_dev, &ss, NULL)
              ice_set_mac_address()

__bond_release_one() restores the permanent MAC in every case except
active-backup with fail_over_mac=active. netif_set_mac_address() calls
the ndo whenever dev_addr differs from the permanent address. That is
true for every slave except the one whose MAC the bond took, and for all
slaves if the bond MAC was set by hand. The team driver restores the MAC
the same way when a port is removed.

ice_set_mac_address() only refuses the change when ICE_DOWN is set or a
reset is in progress:

	if (test_bit(ICE_DOWN, pf->state) ||
	    ice_is_reset_in_progress(pf->state)) {
		...
		return -EBUSY;
	}

Neither is true here, so it goes on to send a second 0x0108 command. That
command carries the permanent MAC and only UPDATE_LAA_WOL:

	flags = ICE_AQC_MAN_MAC_UPDATE_LAA_WOL;
	err = ice_aq_manage_mac_write(hw, mac, flags, NULL);

This write comes after ice_setup_mc_magic_wake() and before
ice_reset(&pf->hw, ICE_RESET_PFR) in ice_deinit_dev().

The driver code doesn't show whether the firmware clears MC_MAG_EN and
WOL_LAA_PFR_KEEP when a later write leaves them out. Either way, the WoL
LAA ends up set back to the permanent MAC after the setup.

The commit message says:

  "Program it before the netdev and the VSIs are torn down, as it was
  done before that commit, so the current netdev address is used again."

Before 5b246e533d01, ice_remove() set ICE_DOWN before calling
ice_setup_mc_magic_wake() and before unregistering the netdev. The MAC
restore during unregister then failed with -EBUSY and could not overwrite
the setup. This patch moves the call but not the ICE_DOWN ordering, and
ice_main.c is not changed later in the series either.

Should ICE_DOWN, or another flag that ice_set_mac_address() checks, be
set before this call? Another option is to call ice_setup_mc_magic_wake()
after ice_unregister_netdev() but before ice_decfg_netdev() and the VSI
teardown.

>  	devl_lock(priv_to_devlink(pf));
>  	ice_dealloc_all_dynamic_ports(pf);
>  	ice_deinit_devlink(pf);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209143152.1367868-1-poros%40redhat.com
