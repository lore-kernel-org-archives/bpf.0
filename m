Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944406;
	b=BmFeyUZBO28KiPyGq12YdOUf+Wj6GUPzufFCDmEoevDLWtj5r6uXbYqfkv1gGhqDGAqo
	 OO2sfgFlA9e8sZfUjrWr1BsqmpyrBGOxAD4+6YrhWiz2k7EUJSYzNEwjmLnoJgd7sEmr6
	 7kKUYdzlzNMZ9qh68pqjDO0eXyR8nxOJTPf9168u2J1BTh+RJOmmyiOfPvNJz8xz6v186
	 edudW3BEDTx7DOTXIrkqKzc1kctI0xsjPop2FpFr8OmTxGX4GZFWXVriv3c1xp3vls2BI
	 ql93HQnBJBoNgXHqxKU8ZC4E5JE4cT3z4F9bqIuj/WxF6ySv88mKriFvyXSKLuwHbbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8/tAa9LyNJUdvRrWUWbD/W7tW7RuwjlgqeWqAgMvUGQ=;
	b=uQrjOa6k0w/EclHGmvh9fdnAAQQlGsJalVX6lMoY08SW0kzEn4G/P9vQnRE9B6ODsV0J
	 L9izoZhq0Ei8WSDq5nePvISAb7O41sIynWde7ex7KNvaPLC1KXy7oZqovQ6tFjaGu7dXU
	 IdMVhUqOtabdHmPHHZck8btz3PRkLvG9LiFvEATQgu8hgBaMkN0Z+rWEyv2EXmDp5wtck
	 iZT4zDoPj4A/m+tUnl4KxI8NoWrBlsrfC5j+0UWief265VVYybB1605WVf36DzCrg2oNU
	 42WlVHS+Qfx6gaNcD+5NBNtH1iVqJIe86henRfQ9+bb3SJxSORUwAr4qZvRR0TRIW6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBPzqwEM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4695C606A31A;
	Tue, 22 Dec 2026 13:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBPzqwEM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A67D1F000DA;
	Tue, 22 Dec 2026 13:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944405;
	bh=8/tAa9LyNJUdvRrWUWbD/W7tW7RuwjlgqeWqAgMvUGQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=HBPzqwEMYiKbLcil3p/MiJcTDamdvaMOHVjFkT/VmvxwnKdZj4p8vBVndQXK0t8gX
	 P10YFio8W9VQ27+q2TQfj0gCo6KFEVHlaV7ztCjxQjuPA31ma4Cd1FnpEmkulDJVoR
	 haxfig9oaWl22Jidpa+cy0A3GI56QSwA2b77mpZKP6stOdHU9cM6b5cdHoF5y/uKEO
	 KBxtnAh5rywa9s9Bxr8sTfrT2zwsapzpiNrEKFKUEaeGniDlfLPNE8kFNqmWi38M3/
	 FWabzmnKtp08plJvC4ZU0tbeM8FJ6kFZ4d652x3DlngF8wg0r0LfI0VnvRAMngNt4L
	 yg3A8+fnnlm1Q==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com,
 andrew+netdev@lunn.ch, netdev@vger.kernel.org, bpf@vger.kernel.org,
 sdf@fomichev.me, horms@kernel.org, ast@kernel.org,
 tirthendu.sarkar@intel.com, aleksander.lobakin@intel.com,
 intel-wired-lan@lists.osuosl.org
Subject: Re: [PATCH net v3] xsk: use pinned UMEM pages for zero-copy Rx frags
In-Reply-To: <179790039688.3133.14912379421227096190@kernel.org>
References: <20261218094350.962097-1-bjorn@kernel.org>
 <179790039688.3133.14912379421227096190@kernel.org>
Date: Tue, 22 Dec 2026 14:00:01 +0100
Message-ID: <87bj6dmpwu.fsf@all.your.base.are.belong.to.us>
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

> [Severity: Medium]
> What happens to the rest of the wire frame when this new check fails on
> a pool without XDP_UMEM_SG_FLAG?
>
> Neither caller drops the remaining descriptors up to EOP. In
> ice_clean_rx_irq_zc():

[...]

> So the tail of an oversized frame, whose bytes the remote sender
> controls, runs through the XDP program at EOP as a separate packet. It
> can then reach the stack through XDP_PASS via xdp_build_skb_from_zc(),
> or be redirected to the socket. The inner L2/L3 headers in that tail
> never went through the filtering that the outer frame did.
>
> The split-on-failure handling predates this patch, since it was added for
> duplicate fill entries. This patch adds a new failure reason that wire
> traffic can hit once local conditions hold.
>
> On 32-bit HIGHMEM, xp_umem_has_highmem() is only checked for mbuf binds
> in xp_assign_dev(). A non-SG zero-copy pool with highmem UMEM pages would
> therefore fail every frag in xsk_frag_mapped():
>
> 	if (PageHighMem(pgs[0]))
> 		return false;
>
> On 64-bit, fill entries still have to pass
> xp_addr_crosses_non_contig_pg(). The failure then needs pages that are
> DMA-contiguous but not adjacent in the linear map, for example with an
> IOMMU. The old code happened to work in that case on x86-64.
>
> The commit message says "In other pools, a failing frag splits the
> frame, as with too many frags." Would it be safer to drop the remaining
> descriptors through EOP here, rather than start a new packet in the
> middle of a frame?

Yes. However, this is separate bug in the drivers. They need to discard
the rest of the frame regardless of why xsk_buff_add_frag() failed.

Maciej mentioned this earlier [1, 2].

I'd prefer to keep the two fixes separate, but given that this patch
adds another way to trigger the bug, it would make sense to get the
driver fixes in first.

Thanks!
Bj=C3=B6rn


[1] https://lore.kernel.org/r/auoKvG01wDpW8uQJ@boxer/
[2] https://lore.kernel.org/r/auoL4CpJvKge6lwS@boxer/

