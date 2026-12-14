Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255090;
	b=B2rgQPVyHPAm+9Hovo3P/1EuuvGjurpZ43I66fPT0G+It1/ABMTN/VY6dx49GX4xGTPx
	 mPr7LzG1wnjmcBSdGGXS4AV7U8MLrWH+tTxlr6yH2SNgyJnqvX5uJVfmXspvyahRLXjai
	 KS/Sb8N1QHjM17mhJvhEBBmJv9Zi+L99DKPq5QuRERxWFhAK576p3p8YL9G5uQDyxSUhL
	 TsyRch6Ts8lCGMPS5qWtPEFUKtFUFBCudmn8EZuumpeL9Unx/oneXaxZVxECA7h561KOC
	 ZP+Z/vDmFUFtgOjJzpkUy+yklLAiuagDFgIpYiPgM3crv5VOj+olROjhZleGzlXLTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=n92dMfZ3DYN6c+ERGWiEDZmbvgRjTh3yLOKN/LOzodY=;
	b=0Tf/rpwjmnDpV6XjK4Cz3ZunNVV8Tw0Svdg2VSjCz5fFKGUoXYcH+p8LzfY75/xnDbWj
	 bu/xK7+tXu7WaJDT6BiFVcN421452Y91k2+wAdm5sXoJlXVuIOyhARgVwHqo2xWS0mfME
	 IbKYl79hPEFBWvwOqa44/Ph/gbArvm4wtod5Oa9fS0av2rwylPX0Xy1C8MgcueAUYzyvs
	 MoWfIvYl4WHuIW7Qf3HRLf+JveY74bWmaxfksiy5Wp8h7m5iArjIX1DKGXoHKoFOhmGeJ
	 gu4AeKYBiXVlcqFdOT5LFQsWorusQ4JM5r5VnK/kk4HC6amUwHkeDhxqCJTykMS+sBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXn8XpD5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF6B606A31D;
	Mon, 14 Dec 2026 13:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXn8XpD5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2B71F00936;
	Mon, 14 Dec 2026 13:31:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255090;
	bh=n92dMfZ3DYN6c+ERGWiEDZmbvgRjTh3yLOKN/LOzodY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=kXn8XpD5PUmsp2c8REXY5vjxDb1Tb8//YE4TfF/UdpuOsDeWq2FXAwVS5KRZHb6rR
	 xAWC+iHUDah5DK7AAEhzrSKu4RcmqRXUbQxq5nQ/D5mUs6m+gh216VqYIWunrDmKff
	 gOM0pI9SjIbYigztqwlzbviGYAro/USPCT5hJxe7kdAdlZelD5W6GPW7PppGUHA12D
	 qNQL5mvPU9Y7OApKYgI/h4cupylivoiLL8sNshqb901Ajfdj2EYTUlDfuljCvW6SIV
	 Yq5uIOvemnhVek1xnpxYBwvDWBmOJuURLqrr3CMFvX8faPuSjtMx88MeEBjpjUtoA2
	 m56c+juFdADHQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, sdf@fomichev.me, ajit.khaparde@broadcom.com,
 somnath.kotur@broadcom.com, michal.swiatkowski@linux.intel.com,
 horms@kernel.org, dw@davidwei.uk
Subject: Re: [PATCH net v2 3/3] bnxt_en: Return XDP_TX fragments when
 freeing a TX ring
In-Reply-To: <179717771312.3136.8113771795459418265@kernel.org>
References: <20261210165050.3047125-4-bjorn@kernel.org>
 <179717771312.3136.8113771795459418265@kernel.org>
Date: Mon, 14 Dec 2026 14:31:27 +0100
Message-ID: <87v74wrntc.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] The commit message and the Fixes tag describe this as a bug in
>   the TPH queue-restart path only, but the main hunk changes behaviour=E2=
=80=A6
>
> --
>
> bnxt_en: Return XDP_TX fragments when freeing a TX ring
>
> With this patch, bnxt_free_one_tx_ring_skbs() returns the fragments of
> in-flight multi-buffer XDP_TX frames to the page pool of their RX ring.
> In the TPH queue restart path, the TX completion ring free and the TX
> ring walk now run in bnxt_queue_stop() after napi_disable_locked().
> Only the HWRM TX ring free stays in bnxt_tx_queue_stop().
>
>> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/eth=
ernet/broadcom/bnxt/bnxt.c
>> index 00a2d5b36c111..5e8ce7cffe861 100644
>> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
>> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
>> @@ -3511,6 +3511,26 @@ static void bnxt_free_one_tx_ring_skbs(struct bnx=
t *bp,
>>  			continue;
>>  		}
>>=20=20
>> +		/* The head of an XDP_TX frame stays on the RX ring, but its
>> +		 * fragments go back to the page pool only on completion, see
>> +		 * bnxt_tx_int_xdp()
>> +		 */
>> +		if (idx < bp->tx_nr_rings_xdp && tx_buf->action =3D=3D XDP_TX) {
>> +			struct page_pool *pool =3D txr->bnapi->rx_ring->page_pool;
>> +
>> +			last =3D tx_buf->nr_frags;
>> +			tx_buf->action =3D 0;
>> +			for (j =3D 1; j <=3D last; j++) {
>> +				tx_buf =3D &txr->tx_buf_ring[(i + j) &
>> +							   bp->tx_ring_mask];
>> +				page_pool_put_full_page(pool, tx_buf->page,
>> +							false);
>> +				tx_buf->page =3D NULL;
>> +			}
>> +			i +=3D last + 1;
>> +			continue;
>> +		}
>> +
>
> [Severity: Medium]
>
> The TPH queue restart path is not the only caller of
> bnxt_free_one_tx_ring_skbs(). bnxt_free_tx_skbs() also calls it:
>
> bnxt_free_skbs()
>   bnxt_free_tx_skbs()
>     bnxt_free_one_tx_ring_skbs(bp, txr, i);
>
> bnxt_free_skbs() is reached from __bnxt_close_nic(),
> bnxt_half_close_nic(), and the error paths of __bnxt_open_nic() and
> bnxt_half_open_nic(). So this branch also changes what happens on every
> ifdown, reset and ring reconfiguration. The commit message doesn't
> mention this.
>
> Doesn't the reasoning in the commit message apply to close as well?
>
> In __bnxt_close_nic(), the TX rings are freed while NAPI is still
> enabled:
>
> __bnxt_close_nic()
>   bnxt_shutdown_nic()
>     bnxt_hwrm_resource_free()
>       bnxt_hwrm_ring_free()
>         bnxt_hwrm_tx_ring_free()
>   bnxt_disable_napi()
>   ...
>   bnxt_free_skbs()
>
> Until bnxt_disable_napi() runs, NAPI can keep handling RX completions
> and XDP_TX them onto the XDP TX ring that was already freed. The XDP_TX
> path in bnxt_xdp.c has no dev_state check; only bnxt_xdp_xmit() checks
> it.
>
> Before this patch, bnxt_free_one_tx_ring_skbs() skipped entries left
> with action =3D=3D XDP_TX, because skb/xdpf is NULL for them.
>
> This gap looks like it goes back to a7559bc8c17c ("bnxt: support
> transmit and free of aggregation buffers"). At that commit,
> bnxt_free_tx_skbs() already handled only XDP_REDIRECT frames and skbs.
>
> The tag here is:
>
>     Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
>
> That commit only added the TX ring free to queue stop. With this tag,
> would stable trees from 5.19 through 6.13 miss the helper change that
> covers the close and reset path?
>
> Could the commit message describe the effect on close and reset? Should
> a Fixes: a7559bc8c17c tag be added, or the message explain why close is
> not affected?

Right, bnxt_free_one_tx_ring_skbs() is also reached through
bnxt_free_skbs() on close, reset and a failed open, so the patch changes
those paths too. The walk is safe there, since __bnxt_close_nic() runs
it after bnxt_disable_napi(), and a failed open runs it before the NAPI
is ever enabled. I will send a v3 that says so in the commits message.

Those paths skipped XDP_TX entries before as well, but on close the NAPI
still runs while the firmware frees the TX rings, so frames that
complete are reaped as usual. Only frames that never complete reach the
walk there. The leak I could reproduce is the restart's, so I'll keep
the Fixes tag.

The other point, NAPI sending XDP_TX frames onto a TX ring that
bnxt_shutdown_nic() already freed, is older (commit 38413406277f
("bnxt_en: Add support for XDP_TX action.")) and separate. With this
patch the walk returns those frames too. This is a follow-up, and not
this series.

pw-bot: cr


Bj=C3=B6rn
