Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350572;
	b=wBrM+koJkx3iZxfAu6IK1aVkBi5ot/wqQtTKzcUoy7pfplxkJshKKmYlLZR88QeYPpKb
	 yf3MzlGJE8pBH1T2yN0lx9jkPY4+NEp76gvT7CsBSZWc3P56+VSB2XFcVMHb/pC3Wxyy2
	 e3+5Xd3sUl4YusRZCwZhKZfXhIFp9VKYqNrNB4MnaNC6Qf2GKuwEYCmQ3Jymjf+vm73nZ
	 jx3cOnYYKzMWirpYpAgw/iLm2+cmQAXGDV5wXPOspe4lbr5rzcr8MSEF0LhDvXbwAWuM2
	 foMrIpU1xhx64a8NdJzo+qMPJOCgq1Jy3Qgo4elg1olX8VwsOjAK0Flc0OWaUE9pBaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350572;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tu/68KPdEI1xhfTKqRfy+njZ1fBXKk42f4VkJsYZ3Go=;
	b=cxR27Edi/lzsoBqWcGa3CxG+30WxqESZQw9X6ybTZ1/sdOr22LxJR1U2EZCHqpVag0tU
	 0j9DqyPDRdQ18/ylaV+0UwGBPK3f/9TuSM1DDPYtZ/1YELB+QPRbFTfnmtH1kaNGIQcXn
	 Us7PYOi+nfMO1AECewVQUR85LxD8vpO+ps5z0eaygDoMWFBUhca7aZNoGhpWDh0DPVBzn
	 DGxyV3VtkuYoKbe4F6tayUkHVaGiQMKwxuhO3//LG4S/jRoInn/VKLt02y0TGus++rzVb
	 42JJmYUGdY1T8beF1Dm5463l5vYqnIPz05o4HG0Xx3qfXHfjAM7ojx+kK2phazChnDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghQJvHti;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F3C606A322;
	Tue, 15 Dec 2026 16:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghQJvHti
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 822241F01564;
	Tue, 15 Dec 2026 16:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350572;
	bh=tu/68KPdEI1xhfTKqRfy+njZ1fBXKk42f4VkJsYZ3Go=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ghQJvHtirXDvJy0ZUIo+eULFGvbB+SZVTnow0zVZ0bqIi8E1ZyLRgjc1OQjdqsF02
	 z3O8g9UQ1uGM7xNYIHmLSRorx1j9Jhit337/062txYarnW0PHqC4Ef1CDpYIRw739n
	 7Jdqfp1JtVoKxdWc0MMEkoyFtkBei2rtUqWIJW5JmjLjPLJvoLBHJ46YKIqPye7owJ
	 WmYu/OF5zhnmzNV4AO5/Xtof3M7c+M0Tz6JXTJS0+uRyntD7YuxlHm9jT1htYoIXEB
	 RUWWvqJ2ldrzlA+ENFZz8TCqYnZQHKFYbsQDyTIKJALoSkS2CcBdBlxffm9p47tmOH
	 xkFDLRBpsvqvg==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, sdf@fomichev.me, michal.swiatkowski@linux.intel.com,
 ajit.khaparde@broadcom.com, somnath.kotur@broadcom.com, horms@kernel.org,
 dw@davidwei.uk
Subject: Re: [PATCH net v3 3/3] bnxt_en: Return XDP_TX fragments when
 freeing a TX ring
In-Reply-To: <179734177811.3136.11441517660048962287@kernel.org>
References: <20261214133447.3099126-4-bjorn@kernel.org>
 <179734177811.3136.11441517660048962287@kernel.org>
Date: Tue, 15 Dec 2026 17:02:49 +0100
Message-ID: <871p7isf9y.fsf@all.your.base.are.belong.to.us>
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
> - [Medium] The commit message and Fixes: tag describe the bug as limited
>   to the TPH queue restart.
>
> --
>
> bnxt_en: Return XDP_TX fragments when freeing a TX ring
>
> This patch makes bnxt_free_one_tx_ring_skbs() return the fragment pages
> of in-flight multi-buffer XDP_TX frames to the RX page pool. It also
> changes the TPH queue restart in bnxt_queue_stop(). The TX completion
> ring free and the TX ring walk now happen after napi_disable_locked().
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
> Does this branch also fix an older leak on the regular close path?

Same question as on v2 [1]. On close, reset and XDP attach or detach,
the NAPI still runs while bnxt_shutdown_nic() frees the rings, so the
XDP_TX frames in flight complete and bnxt_tx_int_xdp() returns their
fragments before the walk runs.

I checked that on a BCM57504 without this series: multi-buffer XDP_TX of
8058-byte frames at MTU 9000 with the XDP ring full, and closes from
link down/up, XDP program swaps, ethtool -L, ethtool -G and MTU changes.

None of the 439 XDP ring walks found a BD in flight, and no page pool
was left holding fragments. The restart is different: it frees the TX
ring with frames in flight that then never complete.

So the Fixes tag stays.

With this patch the walk handles XDP_TX on every path, so close is
covered too if a frame ever fails to complete there.

No respin needed.


Bj=C3=B6rn

[1] https://lore.kernel.org/netdev/87v74wrntc.fsf@all.your.base.are.belong.=
to.us/
