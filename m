Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816450;
	b=M9hT59TWJOvwaXQYexRpApaIt0fWwYrYh19ipDgMRi320G0enfaUjIaKZM7zP51z4agl
	 Hr0X1KJKQvEhG82SOuupZ9x5Rbpbad4g8YyIIAntWPAMSg1hk5Jw/9wT85r8eeseoXWe6
	 5cE4Dx6D7gHL82cEuhmi+DxQlVtQFrFj2a8P8YdQsNg9YwQkutyysFWoVlHaipX+MzjQD
	 qxvqVujzgCATijLDYr+uvC5tTOTcDvf1PiWF4ah50qv0/wElQZ6zr6Rxq+PcW/HbFJ4uz
	 8hQ454LrHJjbqnAp8DE4egn5P/PnsSeFS/Nr2TpYbqkruGjJqmie4/b/YC+8BvxUxng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816450;
	h=Received:DKIM-Signature:From:To:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=d2vt4CMPc445dR9cTnRB72vQC1TXHhufFFFmNYkeagk=;
	b=s/ZV/XLMxRv9nEM4ieQ0aOrn3EktY1kV+bc6WK2Sybw5WL1FMiP12ZVkbhDpptDGjDlL
	 H0IARV3LcokEuhGFaXdnbCYr2SpWwddw3u5BWo+G8YhG4urb8bbg/T7jJx+YYGQ6BF+Ma
	 pil194f++4JC/U51TpUuHtmHz9iVeQgdYWg2COj2H3MjYqwUT2NnRPkeckwAK6iCQCj5V
	 ZNyKuddvW2HSI4WTkdB3G1cIbuC0n0Jm+xeQDTAsNw6Skg8ZujAKoHmv/CAcvtIdrcTM3
	 BlpehebQjLfKcO9HecRoj5JMXltYHAweuZlTWeBoGqSGE92zPpkA6xE3r4EhyOsKvFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzcXQIxI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AC5606A31D;
	Wed,  9 Dec 2026 11:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzcXQIxI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D3C91F00A04;
	Wed,  9 Dec 2026 11:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816449;
	bh=d2vt4CMPc445dR9cTnRB72vQC1TXHhufFFFmNYkeagk=;
	h=From:To:Subject:In-Reply-To:References:Date;
	b=bzcXQIxIpPGi655C9oedBz0kZsqiZVYvmvz2mGIyYLvN0ImqQmxoYdUsN6U+ywoAK
	 Q7dOhnEdfQ2/gpMTM7FtnivV/1gcJ4g/EIJNXO7Bg6W+5EeYsg3kXFClMlnFmauCGZ
	 s9yjQpDoXiVM0t6YCYiYxiR5PiwmLno9uMEYaW8jqAnfIN9sl4jsAJOH3aLofvMjyV
	 7WALkzVF9ahVEvRn5N+yTM4YY5NO3rd7GqOJJBybnyD/RwPOyhRTzQmwwYz3Cm2Rxh
	 +cHyfdSZsApM3tWfeI9Bzh8XYvsli2LEd6ICZaFPtA6lLsHi//t0+SgrllDZc56Tui
	 EasVsmNXtk21g==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
Subject: Re: [PATCH net 3/3] bnxt_en: Return XDP_TX fragments when freeing a
 TX ring
In-Reply-To: <sashiko-outbox-257050@kernel.org>
References: <20261207163704.3826223-1-bjorn@kernel.org>
 <20261207163704.3826223-4-bjorn@kernel.org>
 <sashiko-outbox-257050@kernel.org>
Date: Wed, 09 Dec 2026 12:40:46 +0100
Message-ID: <878q1yy94x.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

sashiko-bot@kernel.org writes:

> [Severity: High]
> Can synchronize_net() really stop NAPI from racing with
> bnxt_free_one_tx_ring_skbs() and bnxt_clear_one_cp_ring() while
> bnapi->napi is still enabled?

No, you're right.

> [Severity: Medium]
> Does adding synchronize_net() inside the bnxt_for_each_napi_tx() loop
> unnecessarily extend the RX blackout during TPH queue restarts?

Yes, and I'll rework this.
