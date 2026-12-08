Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768570;
	b=UlubHfZ+0mVM91rN5dxIK1pRmj8/iXQiWZA++0s2FnZ4LkXtGWtav+hkhBGx/A6VO1N0
	 +Y3RnADcWC3cabuSk2tq66hEGZsZ4Q++iTHJH0VQwNl9Q2JIZuSHF+1101y9O/HPp+kHL
	 bsVt4UiAGwTvFrLnNDTarCGBfZ5BGd6pjGTs1+Sh9o5RvEBd+K5Uz+ISoMGmtGASIMZK3
	 LHDDDWNSaP6nK5U2vhum+/FBMCRtWle3CiDCUekRdp+W4+02k00EO7lvecAJTFFDcu+Zr
	 2Qz6WEm156gcIjsjLySj+gFhUfoAd1qB8X6O39V6LoPCZbbgbGV7VlldI1M+0quIx3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768570;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kAT5uXBMj8Rq0uVwTsqzITNavDCXTlQMVI5BB5LYClk=;
	b=sL8FMOv97IdSP4Ipt2HdiZNvSeEoHoxZ8r8IK9/ttujDOiDHulrEtxRIIF1XCUsIbsng
	 0It86In9QoV4piJV0DG2LOPnEpz/nisBhccRiKaPATn7ZwLICS6bgI8KSRACzHDqt5E+q
	 up7BcyssKM57jQ/I1wcrR6coe8cTXfLuSJgkNcBXij2sCtbRri4KKFgJiMgQnP9vMc9+1
	 Shp39uZlUiOGnJRz7NV1DJKpt5yrA6hfskiN2JW6GsUXbS03ve95mUzQvt6QN89PEkTLi
	 WtZY7E0XwonIizqsSJUblDi+vflqACrEqvPP8kFeuArgkq24neLEJ7yYeHxX9ZnKobQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wn04PyRo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5B860A2601;
	Tue,  8 Dec 2026 22:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wn04PyRo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23CC01F00A14;
	Tue,  8 Dec 2026 22:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768569;
	bh=kAT5uXBMj8Rq0uVwTsqzITNavDCXTlQMVI5BB5LYClk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Wn04PyRo2UJHi+hj9iYsVuQ/CLxHoeshUR2br0EqVdvA/gI9MwDasb3aITr6h3RT4
	 bxmdCHPnxhOK2yGS5fqoDBQwTVQmRLSliHYmRmcVyEyr5C/n5aFmtboZYOsJMIx1cc
	 wI7st82JH8HVqvo9EBawgnmrb5deEwQCoro/y5O7oKIipHvRi4aoAsvb19Lneur/RL
	 JiuFGp/Atw6S6BuTWseBeluPB21fZoE6TkAwudU4rvAvnlSRX489kOSUIHptQm0Bwm
	 NlHFxzevrtrDgJYG6bwOdouN8y6k6vQ7LrR8KTDDcrCLJrnqNLu8dISE/tiu6pNPhZ
	 eXGUcEfMqMuxQ==
Subject: Re: [PATCH net v2 10/10] ice: fix unsigned stat widths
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
Date: Tue, 08 Dec 2026 22:22:47 +0000
Message-ID: <179676856765.3148.11442989339714218933@kernel.org>
In-Reply-To: <20261207102028.1027184-11-poros@redhat.com>
References: <20261207102028.1027184-11-poros@redhat.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch makes vsi->tx_restart, vsi->tx_busy,
  vsi->rx_buf_failed and vsi->rx_page_failed u64…

--

ice: fix unsigned stat widths

This commit changes tx_restart, tx_busy, rx_buf_failed and rx_page_failed
in struct ice_vsi from u32 to u64. ice_update_vsi_ring_stats() fills them
with sums of 64-bit per-ring counters, and before this change the
ethtool statistics wrapped at 2^32.

> diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
> index 432da05c48c08..a14e290ef27af 100644
> --- a/drivers/net/ethernet/intel/ice/ice.h
> +++ b/drivers/net/ethernet/intel/ice/ice.h
> @@ -345,10 +345,10 @@ struct ice_vsi {
>  	u64 tx_linearize;
>  	DECLARE_BITMAP(state, ICE_VSI_STATE_NBITS);
>  	unsigned int current_netdev_flags;
> -	u32 tx_restart;
> -	u32 tx_busy;
> -	u32 rx_buf_failed;
> -	u32 rx_page_failed;
> +	u64 tx_restart;
> +	u64 tx_busy;
> +	u64 rx_buf_failed;
> +	u64 rx_page_failed;

[Severity: Low]
Can these widened fields be torn on 32-bit builds?

ICE in Kconfig does not depend on 64BIT, and ice_osdep.h has a
CONFIG_64BIT-off branch. On 32-bit, a u64 load or store is done as two
32-bit accesses. The fields are still written and read with no
u64_stats_sync, seqcount or lock.

The writer is ice_update_vsi_ring_stats(), which does plain stores after
rcu_read_unlock():

drivers/net/ethernet/intel/ice/ice_main.c:ice_update_vsi_ring_stats() {
    ...
	rcu_read_unlock();

	/* Save non-netdev (extended) stats */
	vsi->tx_restart = tx_stats.tx_restart_q;
	vsi->tx_busy = tx_stats.tx_busy;
	vsi->tx_linearize = tx_stats.tx_linearize;
	vsi->rx_buf_failed = rx_stats.rx_buf_failed;
	vsi->rx_page_failed = rx_stats.rx_page_failed;
    ...
}

Three paths reach this function, and they can run at the same time:

  ice_watchdog_subtask()->ice_update_vsi_stats(), from the service task
  __ice_get_ethtool_stats()->ice_update_vsi_stats(), under rtnl
  ice_get_stats64(), which can be called without rtnl (/proc/net/dev)

The reader is __ice_get_ethtool_stats(). Since sizeof_stat is now
sizeof(u64), it takes the u64 branch:

drivers/net/ethernet/intel/ice/ice_ethtool.c:__ice_get_ethtool_stats() {
    ...
	for (j = 0; j < ICE_VSI_STATS_LEN; j++) {
		p = (char *)vsi + ice_gstrings_vsi_stats[j].stat_offset;
		data[i++] = (ice_gstrings_vsi_stats[j].sizeof_stat ==
			     sizeof(u64)) ? *(u64 *)p : *(u32 *)p;
	}
    ...
}

When a sum carries into the high word, a reader could combine the low
half of one value with the high half of another. Two writers could also
interleave their half-stores and leave a mixed value in the field until
the next update.

The effect is limited to a briefly wrong sample of tx_restart, tx_busy,
rx_alloc_fail or rx_pg_alloc_fail. The neighbouring tx_linearize,
eth_stats and net_stats fields already use the same unsynchronized u64
pattern, and i40e does the same after commit 3b8428b84539. So this
follows existing practice and does not need to block the patch.

Would it be worth converting these counters to u64_stats_sync in a later
change?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207102028.1027184-1-poros%40redhat.com
