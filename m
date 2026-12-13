Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175078;
	b=VQAuoIh4mKEXNgEuv/Uohxm+ISgclNNcczZzSIM8CBTxUIRFjkZaKsfOThINyboYWl0O
	 O0jKqt5gVsGmFGSaQb8TOYYb7kgEmpBpUNOhQgS3VkjK3KUDt4bn/AlFffw/TtpiGmUmQ
	 6XyX7j5B/UZzkTWwKgtIlFBj1xaIEJd1ZlZycVa1bWgeY7dST+TJ8ICk9A4H2R6MNnYju
	 ow86dRkY9+VHzU7hc4qGdXsL2Idj6jNb1407e0JAwuXEzgVrJIkvjVKsGbLIDTJcht2KX
	 j0kS+4izuC1pfrdOJ8AL1vSxncF7zACHkP9UkCsAqWaljou2ehdRQLtlhcyaCakAS1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175078;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4TXG3y9/HdGdirwqm2WHtpH+TNLVwqD0t2fQQ1BygtQ=;
	b=axDPyDPexGMOLvrLP1KgVXvP+W07LmAkfzxNIGomGXXAdHqilbcSNanwQrv1dihiD2Zr
	 u52lljO/o/FjBS2C10j0HF3PO1FPGnnGNI0GLqjoqPVWBopLZpCgM71oZZTGakkTUGLXi
	 Dud/D38oWKpPLvUB47tjWqDrPk3rdewg5DTneoCkt297yT02sIppFbQ+1nk41vfJsQb7f
	 guVJ99mnMHnKSWaz/OPXrOXJfNTNz1ODb2qOja4VFjko0EG1zIRi1hgV50fmoS/VKaEKx
	 7Ja9b5BrYfJGi+MT5ZVtEaWs/VZAhGO2fMlEaaQLfVoh0v07o1661kUMwc5MfczgAhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJZfDTIf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671E8606A327;
	Sun, 13 Dec 2026 15:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJZfDTIf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B23341F00936;
	Sun, 13 Dec 2026 15:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175078;
	bh=4TXG3y9/HdGdirwqm2WHtpH+TNLVwqD0t2fQQ1BygtQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EJZfDTIfqFVtiy7FwZCe/Kz8tjQz44URACpt8KAjzPRSGKPy8K+usOspy4hxMUh9v
	 /N0v49AULPT8jXPWJJjutcbvtt65/XZvmcI6FOr5HX++0hEeDNxcKJtErMDaSTflOa
	 GAG5fAJLpFLsttCOrCtj18B/Cj26/Xl9Dr0x//7XedaQRNKvyiLc+bI+azxgJuXBal
	 +SyhHRR1Ci19aNP622QduTMDO0hbhvtfSldLa+e6OQh4Tc7ABhsJ+e2cz6wWAOzOt6
	 l1D1ncwYrsF9WwNDSeCeZS13VEhZw+IaRw0ipCbk/YHCYoyoKcJYWGKh7prXPyhUGp
	 J6stiTuqwCW3g==
Subject: Re: [PATCH net v3 03/10] ice: stop the LAN Tx queues when
 ice_vsi_open() fails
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
Date: Sun, 13 Dec 2026 15:17:56 +0000
Message-ID: <179717507627.3136.17022585698513714543@kernel.org>
In-Reply-To: <20261209143152.1367868-4-poros@redhat.com>
References: <20261209143152.1367868-4-poros@redhat.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] A failed ice_up_complete() hangs ice_vsi_open() forever, with
  RTNL held.

--

ice: stop the LAN Tx queues when ice_vsi_open() fails

This commit stops the LAN and XDP Tx queues on the ice_vsi_open() error
paths that run after ice_vsi_cfg_lan(). Without that, a later open fails
when it tries to add the same queues again. The ice_up_complete() failure
path keeps using ice_down(), then frees the IRQs and jumps past the new
Tx stop step.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index e00f3fa8e88b2..3824823a499cd 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -7533,8 +7533,14 @@ int ice_vsi_open(struct ice_vsi *vsi)
>  
>  err_up_complete:
>  	ice_down(vsi);
> +	ice_vsi_free_irq(vsi);
> +	goto err_setup_rx;

[Severity: High]

The commit message says:

  "The ice_up_complete() failure path already does it through ice_down(),
  so let it skip the new step."

Can this path actually get past ice_down()?

ice_up_complete() fails in only one place, and that is before NAPI is
enabled:

ice_up_complete() {
    ...
	err = ice_vsi_start_all_rx_rings(vsi);
	if (err)
		return err;

	clear_bit(ICE_VSI_DOWN, vsi->state);
	ice_napi_enable_all(vsi);
    ...
}

ice_up_complete() is the only caller of ice_napi_enable_all(). On this
path the q_vector NAPI instances are therefore still disabled. Their
SCHED and NPSVC bits are still set, either by netif_napi_add() or by the
napi_disable() from the previous close.

ice_down() then calls ice_napi_disable_all(). That function calls
napi_disable() on every q_vector that has rings and does not check
whether NAPI was ever enabled:

		if (q_vector->rx.rx_ring || q_vector->tx.tx_ring)
			napi_disable(&q_vector->napi);

napi_disable_locked() then waits here:

		while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
			usleep_range(20, 200);
			val = READ_ONCE(n->state);
		}

Would this loop run forever when ice_pf_rxq_wait() returns -ETIMEDOUT
during ice_vsi_start_all_rx_rings()? RTNL is held at that point, both
from ice_open()->ice_open_internal()->ice_vsi_open() and from the reset
rebuild path through ice_ena_vsi().

If so, the new ice_vsi_free_irq() and goto err_setup_rx after ice_down()
are never reached. The hang was already there with the old
err_up_complete: ice_down(vsi) code. This patch, though, depends on that
same path to clean up the Tx queues.

Could this label drop ice_down() and use the explicit steps instead?
That would mean freeing the IRQs, stopping the Tx queues and stopping
the Rx rings directly.

>  err_set_qs:
>  	ice_vsi_free_irq(vsi);
> +stop_tx:
> +	ice_vsi_stop_lan_tx_rings(vsi, ICE_NO_RESET, 0);
> +	if (vsi->xdp_rings)
> +		ice_vsi_stop_xdp_tx_rings(vsi);
>  err_setup_rx:
>  	ice_vsi_free_rx_rings(vsi);
>  err_setup_tx:

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209143152.1367868-1-poros%40redhat.com
