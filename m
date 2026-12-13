Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175082;
	b=2+VcwtrpoPUmsgj9lQB+JRet3PvwLqPvDMvIMlRp80CB3YpcxrwGcHqtDY9UsPZAPyJZ
	 XbjfnhFhIDw0Q7XCQ7zvYl7lTmJteAWZbUZse2zQ+GdtpSARbB1n9wTFuC3kDQCcL+WZq
	 3Iq85lDaAnN0Q5tC/9L/Tdu6UOiPyAjThp3tdyUHYx5GV0pK2Zle40uKTXQrFDNjVGXgC
	 sKuG/Plu39NCpbmlltuirZQHAL3Oc7Z8cYFxrOtLJd22b9W1gbus1JfaaFlbr7Ksf+zfy
	 8REwHFLK8Z9OYwsUIJVi/Wjswes3jgx9FuEQpE8cuDYT5ZxJUuaZAqM9lxOpvk6D3jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175082;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nFHEHf6ZoO7yI68w2Mc5mokUZ482lugJbryWBS3W3xw=;
	b=NvRrZFt1gcY9ymiHYjrw2SCTgUS6mJO70wkB764gW6fmETvsRgPDay64Eec2itkRDj+O
	 Y/G4yhYG6sudY24J7k8+yRTmdaVEbqiKAVQvsAJhI3qcXx4mvJgKpa6QFzOL8GfNCrPGN
	 kO3OuwnOAuH++XOqTpbI70zWIX4cWy5CHvHCdGXjQk2635z3TvaVp0ACp1U/NHNy3kmXF
	 oiKOT0P1j6zcBu4GOlKRnygo5flytxhRaHigwoz1AVxoJjl6J/wBGtw9QQYDqTIfTw66E
	 fBiXdd0jeCuK3VQttdit9uAsi5LeS79Q1dbaCqzAYUW2lrKizgma4Aq5J5ucS4L+WUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hV+5Kyox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5FE606A681;
	Sun, 13 Dec 2026 15:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hV+5Kyox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F23EC1F01567;
	Sun, 13 Dec 2026 15:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175082;
	bh=nFHEHf6ZoO7yI68w2Mc5mokUZ482lugJbryWBS3W3xw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hV+5Kyox08uShpo7xxfnhUgACItqIER5yXC6NsRKliS/aWLPipdD64vtyilpgNlyX
	 URZbVBiqitVfrznfndnUfqeVmO1n/iOLAwayNbAFbJMiH/DchO0vxENsnUzKaCqD2S
	 fsS+m7fwGnTCd50rY/KRzJSFmme8L5kD7YKRCAsfrET5CNZ3vn+lwNT+pEHYR2rstQ
	 +k0zRmRgO5OKNYxC5/2zkSCOtI9iF8DSvgI/qNI/hW9NwfkiVvvDucWZftcm0e5IvS
	 9CUqBGgGy+Wef7dCngHnuVr3dpbOg3wvlb0YAcOAZy6CiNaUrPchza2erQtVU4wrp/
	 JbzQf3o4w7Vaw==
Subject: Re: [PATCH net v3 07/10] ice: take the switch rule AQ error from the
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
 ivecera@redhat.com, aleksandr.loktionov@intel.com
Date: Sun, 13 Dec 2026 15:18:00 +0000
Message-ID: <179717508050.3136.6263041924391548719@kernel.org>
In-Reply-To: <20261209143152.1367868-8-poros@redhat.com>
References: <20261209143152.1367868-8-poros@redhat.com>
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

- [Medium] ice_vsi_sync_fltr() now takes the MAC-filter-overflow (forced
  promiscuous) branch only when err == -ENOSPC.

--

ice: take the switch rule AQ error from the response descriptor

This patch makes ice_aq_sw_rules() read the AQ error from the returned
descriptor instead of the shared hw->adminq.sq_last_status, and only
when the command failed. A firmware ENOSPC on add_sw_rules is now
translated to -ENOSPC, and ice_vsi_sync_fltr() checks err == -ENOSPC
instead of sq_last_status before it enters the MAC filter overflow
handling.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 5a4afb2667020..ea2bac7df4ac7 100644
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
> +	}

[Severity: Medium]
Can ice_vsi_sync_fltr() still skip the forced promiscuous fallback when
the ENOSPC comes from some other command on the MAC add path?

Only add_sw_rules gets the -ENOSPC translation here. Suppose the MAC
already has a rule on another VSI, for example a multicast address
shared by the PF and its VFs. The add then goes through:

ice_fltr_add_mac_list()->ice_add_mac()->ice_add_rule_internal()->
    ice_add_update_vsi_list()

ice_add_update_vsi_list() sends two other commands:

    status = ice_create_vsi_list_rule(hw, &vsi_handle_arr[0], 2,
                                      &vsi_list_id,
                                      new_fltr->lkup_type);
    if (status)
        return status;
    ...
    status = ice_update_pkt_fwd_rule(hw, &tmp_fltr);

The path ice_create_vsi_list_rule()->ice_aq_alloc_free_vsi_list()->
ice_aq_alloc_free_res() sends alloc_res and returns its status
unchanged. ice_update_pkt_fwd_rule() and ice_update_vsi_list_rule() send
ice_aqc_opc_update_sw_rules.

If firmware returns ENOSPC for either one, ice_sq_send_cmd() reports it
as -EIO:

    if (!status && retval != LIBIE_AQ_RC_OK)
        status = -EIO;

The old sq_last_status check also caught ENOSPC from these commands, as
long as no other command overwrote the field first. With the
err == -ENOSPC check, these failures now take the out label. That sets
the FLTR_CHANGED bits again, and ice_sync_fltr_subtask() then sets
ICE_FLAG_FLTR_SYNC again:

    if (pf->vsi[v] && ice_vsi_fltr_changed(pf->vsi[v]) &&
        ice_vsi_sync_fltr(pf->vsi[v])) {
        /* come back and try again later */
        set_bit(ICE_FLAG_FLTR_SYNC, pf->flags);
        break;
    }

Would the same failing add, and its "Failed to add MAC filters" message,
then repeat on every service task run? It also looks like
ICE_FLTR_OVERFLOW_PROMISC would never be set, so the VSI would not
receive traffic for that address.

The driver source doesn't show whether firmware reports VSI list
exhaustion or update_sw_rules failures as LIBIE_AQ_RC_ENOSPC. If it can,
would it make sense to carry the descriptor's AQ error through the
alloc_res and update_sw_rules paths as well? Another option is to report
the failing command's AQ error back to ice_vsi_sync_fltr().

>  
>  	if (!status) {
>  		if (opc == ice_aqc_opc_add_sw_rules)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209143152.1367868-1-poros%40redhat.com
