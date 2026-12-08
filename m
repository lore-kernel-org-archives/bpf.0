Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768565;
	b=iKgSnxhzqCdwMAzGvjt/ROMNUcsJzhUeIDIJkbW/F064+oO+TP6jSAZCKgnqJLlmst1o
	 R0A9coYG7VtZYKl/Z206VPK7XuMwwIZZS4SLK14YmP3kTwbqRZdpyeH/QbUWmVi9chSuA
	 yIoWoRiMl7sJ6+amEkgDR6Z8/6bpyUzw4HTTbMr2s3ENy1TD2iKzDOgXw/l8G0buJjAab
	 jMhcudADoYDNQUqh0zPuweLnWpCifk2YNW90Hn7QLujnHZvx/ljJdayvsh+dL6BS1YM4O
	 KQub1v86+mzIyiuZy3zFnLB2Ui80meb4LVfja5vlwYP5xoak0FVf0+Qtwt7vVaiDemg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768565;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HULHAgLY5Mu+uOJF3nb779mDPfjYgn2qB8Yt3g+9lw8=;
	b=X7z8LpLT/AxQ727bp3Y97hpDjfucdnjgCtuxuzIgYtNY6m6EMI01iab9i4Zgc91fcU5r
	 jUFDlR71TjbjHeS2oFPzoXIlWtlfIIkIVV04e5Qa3aEVAeIP1qYAV6E750QdWjal5uFbY
	 B78vwF7I6O4oOWuiGwNZLzwVh51Fr2kWJF6px6ji+xeNsPHpWNcVHxYUmgp7D13XOOC0x
	 d32vOpk2LQxHdMUERhuY8ewbHXVC0lggiLSZxkGh2yNBy9RwtAjSanXiIefhXaj1mMVr1
	 lvw19NPA/TqVkz46KnpJme6ZTUfP0BwVs7Jy3CUIcbSs+wvlT/Ex8jNEUup5FNcc9bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqMZbdsI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9B2606A686;
	Tue,  8 Dec 2026 22:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqMZbdsI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31B01F00A06;
	Tue,  8 Dec 2026 22:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768565;
	bh=HULHAgLY5Mu+uOJF3nb779mDPfjYgn2qB8Yt3g+9lw8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FqMZbdsIgFMvVYS8wu0wo9cif8diQj6cANn456uG+H4YExYiUu5O+SCDM4sJqQBDo
	 eN5q/pPAXJe6KGx4HLfGOQjAnBDkh3PjQvT9jTwdYREjuU6y3FOTHn1ikTFbIt3a3t
	 J4sjJrsK/LZkg7sEBXyCkXlhrVplZhkj20OAOXe55e/5ThX6pjiFah3rb1184LRn82
	 n/uuSDZoZvxpcD3tDDvtDslDjU3Q6X971rlr4MU6WVf3TvPsXNc1zI2RxuuninO9SR
	 0kAzexebyonPavcgVOSH4vcopUDBjaYSkpLXrONcQgBYHsRtO1dha94wITn7oxoe2d
	 pZvg5P5J7/YTw==
Subject: Re: [PATCH net v2 07/10] ice: take the switch rule AQ error from the
 response descriptor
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
Date: Tue, 08 Dec 2026 22:22:43 +0000
Message-ID: <179676856339.3148.1381572734609643423@kernel.org>
In-Reply-To: <20261207102028.1027184-8-poros@redhat.com>
References: <20261207102028.1027184-8-poros@redhat.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch makes the MAC filter overflow branch of
  ice_vsi_sync_fltr() run reliably on a firmware ENOSPC, but that branch…
- [Low] In ice_vsi_sync_fltr()
  (drivers/net/ethernet/intel/ice/ice_main.c, around line 384), the new…
- [Low] Before the patch, ice_vsi_sync_fltr() looked at sq_last_status,
  so (apart from the race) it saw LIBIE_AQ_RC_ENOSPC from whichever AQ…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is on the
  MAC add path whose result the patch now relies on.

--

ice: take the switch rule AQ error from the response descriptor

ice_aq_sw_rules() no longer reads the shared hw->adminq.sq_last_status
after the send. On failure it now decodes the AQ error from the
descriptor retval that ice_aq_send_cmd() copies back, translating ENOENT
on removal/update to -ENOENT and ENOSPC on add to -ENOSPC. ice_vsi_sync_fltr()
now checks err == -ENOSPC instead of sq_last_status.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index d06bd5f28509f..bbc20f362c440 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -383,7 +381,7 @@ static int ice_vsi_sync_fltr(struct ice_vsi *vsi)
>  		 * should go into promiscuous mode. There should be some
>  		 * space reserved for promiscuous filters.
>  		 */
> -		if (hw->adminq.sq_last_status == LIBIE_AQ_RC_ENOSPC &&
> +		if (err == -ENOSPC &&
>  		    !test_and_set_bit(ICE_FLTR_OVERFLOW_PROMISC,
>  				      vsi->state)) {
>  			promisc_forced_on = true;

[Severity: High]
With this change, a firmware ENOSPC now reliably reaches the overflow
branch in ice_vsi_sync_fltr(). Does that branch actually put the VSI into
promiscuous mode?

promisc_forced_on only gets the code into the promisc block further down:

	if (((changed_flags & IFF_PROMISC) || promisc_forced_on) ||
	    test_bit(ICE_VSI_PROMISC_CHANGED, vsi->state)) {
		clear_bit(ICE_VSI_PROMISC_CHANGED, vsi->state);
		if (vsi->current_netdev_flags & IFF_PROMISC) {
			/* Apply Rx filter rule to get traffic from wire */
			...
		} else {
			/* Clear Rx filter to remove traffic from wire */
			if (ice_is_vsi_dflt_vsi(vsi)) {
				err = ice_clear_dflt_vsi(vsi);
			...
			if (!(vsi->current_netdev_flags & IFF_ALLMULTI)) {
				err = ice_clear_promisc(vsi,
							ICE_MCAST_PROMISC_BITS);

The choice between setting and clearing looks only at IFF_PROMISC in
current_netdev_flags, and the overflow path never sets that flag. Unless
the user already enabled promisc, the else branch runs. It clears the
default VSI rule and the multicast promisc bits instead of setting them.
ICE_FLTR_OVERFLOW_PROMISC is not read anywhere else.

The overflow branch also sets err = 0 and skips the out label. So the
addresses that did not fit are not retried, because __dev_uc_sync() and
__dev_mc_sync() already marked them synced. Meanwhile the log says
"Reached MAC filter limit, forcing promisc mode on VSI".

This decision logic dates back to e94d44786693, which is one of the Fixes:
tags. The point of this patch is to make the overflow handling run, so
should the promisc decision also take the overflow state into account?
i40e does that in i40e_sync_vsi_filters():

	cur_promisc = (!!(vsi->current_netdev_flags & IFF_PROMISC) ||
		       new_overflow);

[Severity: Low]
Can err == -ENOSPC here also mean that the admin send queue is full, and
not that the switch table is full?

ice_sq_send_cmd() returns -ENOSPC before the command ever reaches
firmware:

	if (ice_clean_sq(hw, cq) == 0) {
		ice_debug(hw, ICE_DBG_AQ_MSG, "Error: Control Send Queue is full.\n");
		status = -ENOSPC;
		goto sq_send_command_error;
	}

In that case, desc in ice_aq_sw_rules() was zeroed by
ice_fill_dflt_direct_cmd_desc() and never written back. So aq_err is 0, and
the driver's -ENOSPC is passed up unchanged:

ice_create_pkt_fwd_rule()->ice_add_rule_internal()->ice_add_mac()->
ice_fltr_add_mac_list()

ice_vsi_sync_fltr() would then log the MAC filter limit warning and set
the sticky ICE_FLTR_OVERFLOW_PROMISC bit. It would also return 0 without
setting ICE_VSI_UMAC_FLTR_CHANGED/ICE_VSI_MMAC_FLTR_CHANGED for a retry.

Before this patch, sq_last_status would have been LIBIE_AQ_RC_OK in this
case, so the failure took the generic error path.

This needs firmware to stop consuming the send queue, so it is unlikely.
Would it make sense to keep the two cases distinguishable, for example by
mapping one of them to a different errno?

> diff --git a/drivers/net/ethernet/intel/ice/ice_switch.c b/drivers/net/ethernet/intel/ice/ice_switch.c
> index ecd021bbc98f8..1c96414ab87ed 100644
> --- a/drivers/net/ethernet/intel/ice/ice_switch.c
> +++ b/drivers/net/ethernet/intel/ice/ice_switch.c
> @@ -1958,9 +1958,16 @@ ice_aq_sw_rules(struct ice_hw *hw, void *rule_list, u16 rule_list_sz,
>  	desc.flags |= cpu_to_le16(LIBIE_AQ_FLAG_RD);
>  	cmd->num_rules_fltr_entry_index = cpu_to_le16(num_rules);
>  	status = ice_aq_send_cmd(hw, &desc, rule_list, rule_list_sz, cd);
> -	if (opc != ice_aqc_opc_add_sw_rules &&
> -	    hw->adminq.sq_last_status == LIBIE_AQ_RC_ENOENT)
> -		status = -ENOENT;
> +	if (status) {
> +		enum libie_aq_err aq_err = le16_to_cpu(desc.retval) & 0xff;
> +
> +		if (opc != ice_aqc_opc_add_sw_rules &&
> +		    aq_err == LIBIE_AQ_RC_ENOENT)
> +			status = -ENOENT;
> +		else if (opc == ice_aqc_opc_add_sw_rules &&
> +			 aq_err == LIBIE_AQ_RC_ENOSPC)
> +			status = -ENOSPC;

[Severity: Low]
Does checking only the return code catch fewer overflow cases than the
old sq_last_status check did?

Apart from the race, the old check saw an ENOSPC from whichever AQ command
in the MAC add chain failed last. The new check depends on -ENOSPC coming
back, and only the add_sw_rules opcode is translated here.

When the MAC is already in use by another VSI, ice_add_rule_internal()
goes through ice_add_update_vsi_list(), which issues other AQ commands:

ice_add_update_vsi_list()->ice_create_vsi_list_rule()->
    ice_aq_alloc_free_vsi_list(..., ice_aqc_opc_alloc_res)

ice_add_update_vsi_list()->ice_update_vsi_list_rule(...,
    ice_aqc_opc_update_sw_rules, ...)

If firmware reports ENOSPC on one of these, the error still comes back as
-EIO, and ice_vsi_sync_fltr() no longer enters the overflow handling.
Whether firmware actually returns ENOSPC for these opcodes cannot be
verified from the driver source.

> +	}
>  
>  	if (!status) {
>  		if (opc == ice_aqc_opc_add_sw_rules)

[Severity: High]
This isn't a bug introduced by this patch, but it is on the MAC add path
whose return code ice_vsi_sync_fltr() now depends on.

ice_add_rule_internal() drops filt_rule_lock after a failed lookup and
before the new rule is linked:

	m_entry = ice_find_rule_entry(hw, recp_id, new_fltr);
	if (!m_entry) {
		mutex_unlock(rule_lock);
		return ice_create_pkt_fwd_rule(hw, f_entry);
	}

ice_create_pkt_fwd_rule() then inserts into the shared per-hw list with
no lock held:

	recp = &hw->switch_info->recp_list[l_type];
	list_add(&fm_entry->list_entry, &recp->filt_rules);

ice_remove_rule_internal(), however, does list_del() and devm_kfree() on
the same list under filt_rule_lock.

Nothing else serializes callers of the MAC recipe. For example:

ice_set_mac_address() (rtnl)->ice_fltr_add_mac()->ice_add_mac()->
    ice_add_rule_internal()

can run at the same time as the service task's ice_vsi_sync_fltr(), or
the VF virtchnl ice_vc_add_mac_addr()/del handlers.

Can an unlocked list_add() at the head, racing a locked list_del() of the
first entry, lose the new entry or leave filt_rules pointing at a freed
ice_fltr_mgmt_list_entry? Two concurrent adds of the same filter could
also both miss the lookup and both program the hardware.

Separately, the non-atomic hw->switch_info->rule_cnt += / -= updates
below run from callers that do not share a common lock.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207102028.1027184-1-poros%40redhat.com
