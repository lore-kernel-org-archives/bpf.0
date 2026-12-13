Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175087;
	b=fB5e5oiVhoHA5IaDs+oUUqq6blKPT0c0mSqd88muU+jGWibZ23bKMNhFU6rsVdZ4JUei
	 deu/jQh2hGNWaRMgylNMDK3IT83K9FlNL2J4FnG5bX9Uo6jHrGnGDFccEI6wrAheC1hn6
	 o/MM1Li4pOn7HZyZQN/ywjMnjmlf7vFOflm3XRM2l9W6H9YmR6oMbtEclCzs5iwagxbdX
	 Zcb57VMVswIWEZbcTXqAMdPzc1llfVJ1FFFsjppIc4PmuLxyulR6NaDdDl2G9gUWB9CV/
	 lbytIphx9xzHcYffLcxgHZiQbiycdSAyh32l0c7ie/2M2fM5vBX6Ydu2UMMJkhFDm/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175087;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tM8gshtGiG0h29bKuOecvFvHRIAFb1bINBwqWJjyOhQ=;
	b=Cy7KUS90I1hiITQC3a2qKUurHAo3v1GMGsjFAP0wb7JREUNBO+MJPnQgO8gi2rRkpCEu
	 dPQbWZpPxINGkstvw88w7A6BJB0vcyuMaDkBeh5mM58Z+ecBKU4DfaBr3P9tHG/fJjwtW
	 HeYEcObMiy259skaeyxh5uns/7ngM0BJG8DqYhiWRtr5MQbgZor8P8hcwKHfmk0sQxuxy
	 KABZkewosY0s16jO/DjEdGQGI3JEigUkJWfSi4cRPGwb5bF3jlF2W4T4ewYjbBFM2nqEZ
	 ndEnyvSiY6dJToP5+QjOSX1hJ7zYXy62U2XqaRN0WqY1en7TD9dKFQTOf0gONdPAjig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDfpguYv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450C5606A6A5;
	Sun, 13 Dec 2026 15:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDfpguYv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 882271F0156F;
	Sun, 13 Dec 2026 15:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175087;
	bh=tM8gshtGiG0h29bKuOecvFvHRIAFb1bINBwqWJjyOhQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QDfpguYvDF1x8m4laPFKlKfbAHHEiZsNbxRO0hMcMfOUc/QY0PIDP6raE/augpQ0h
	 f9rXGpQ/g/3mDzZK2MDcMPSxdTuVgHU0+FZ5EjW1ExCSEr3sIiWNAwsWmDReylK/wa
	 i2YI2fEdR+lsERKX0szUJj+w7VAw13V1JerSqLxSjmh60jETW34VcFNcbzBDHA36KF
	 EKpBrbHtOBvCbAVv9T1jV8HGm2WNiAkeyUlDZ+uRh3HFkpo8q2aLkw9Ot0b6VSZraH
	 tCLfiu+UjF4QTcZ3oiUjFLcPTT5poV5/7cxiG2RHuTbat0hz4GSkbp5m50qf4jx9+t
	 BGIChimLh8dHA==
Subject: Re: [PATCH net v3 10/10] ice: fix unsigned stat widths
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
Date: Sun, 13 Dec 2026 15:18:05 +0000
Message-ID: <179717508513.3136.17980250204393524564@kernel.org>
In-Reply-To: <20261209143152.1367868-11-poros@redhat.com>
References: <20261209143152.1367868-11-poros@redhat.com>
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

- [Low] This patch widens four fields in struct ice_vsi from u32 to u64:
  tx_restart, tx_busy, rx_buf_failed and rx_page_failed.

--

ice: fix unsigned stat widths

This commit changes four struct ice_vsi fields (tx_restart, tx_busy,
rx_buf_failed and rx_page_failed) from u32 to u64. They are filled from
sums of the 64-bit per-ring counters, and as u32 they were truncated.
It mirrors the i40e fix in commit 3b8428b84539.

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
Can these widened counters tear on 32-bit kernels?

ice_update_vsi_ring_stats() in ice_main.c writes them with plain stores
after rcu_read_unlock(). No lock or u64_stats_sync is held:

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

ICE_STAT() uses sizeof_field(). Because of that, this change also switches
the reader in __ice_get_ethtool_stats() in ice_ethtool.c to a plain 64-bit
load, with no fetch/retry loop:

drivers/net/ethernet/intel/ice/ice_ethtool.c:__ice_get_ethtool_stats() {
    ...
	for (j = 0; j < ICE_VSI_STATS_LEN; j++) {
		p = (char *)vsi + ice_gstrings_vsi_stats[j].stat_offset;
		data[i++] = (ice_gstrings_vsi_stats[j].sizeof_stat ==
			     sizeof(u64)) ? *(u64 *)p : *(u32 *)p;
	}
    ...
}

Several paths can write these fields at the same time:

  ice_watchdog_subtask()->ice_update_vsi_stats()->ice_update_vsi_ring_stats()
    (service task, no rtnl)
  __ice_get_ethtool_stats()->ice_update_vsi_stats()
    (under rtnl)
  ice_get_stats64()->ice_update_vsi_ring_stats()
    (from dev_get_stats(), e.g. /proc/net/dev, under RCU only)

On a 32-bit build, a u64 store or load is done as two 32-bit accesses. An
ethtool -S read can land between the two halves of a store, or two writers
can interleave their halves. If the low word is carrying at that moment,
the reported value would be off by about 2^32 until the next service task
update.

The ice Kconfig has no 64BIT dependency, so 32-bit builds are possible.
As u32, each of these fields was a single-word access and could not tear.

tx_linearize and vsi->net_stats already use the same unprotected pattern.
Should these counters be covered by u64_stats_sync, as the networking
driver guidelines suggest for 64-bit stats?

>  	u16 num_q_vectors;
>  	/* tell if only dynamic irq allocation is allowed */
>  	bool irq_dyn_alloc;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209143152.1367868-1-poros%40redhat.com
