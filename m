Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816597;
	b=3vUhu2JQP6vsLV9/I2T7Z0krKFrtVvjVFHrQOTAnr1Cv+oUEnOLKqs28k86IZamFocCT
	 T/az1bQX8uKL/BgZ1JrDgvQ15iDd/QYt7OViii7w+WsZh8/WAXTdMPl1PBRC3B9C6Ne4g
	 gkz+ZB5HJ21m5SPx6gb/4tp1MrHBjVKkCYbg4HEwwIb2bOrBLHzGIox27rsZ849czDyDC
	 9MKtqMNYpe9DYN6S6JN+I5cBdyIbdxbDHJqygK0x3T7tqhPQIZuGrn2zoLLgfm6P88UoQ
	 be+nswKD//4q6XhsUM/Z3hOblLgEOXjSbcox4d0XK7sPTw5DqIsoggpEvqGL34ZjYxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=i+lAwW0Vm/pnFZtBLIYfjYxHFMd9Jpap2ZsyFaLVzKQ=;
	b=MAjcCwOYvokVLuNG5iDLPAAGU0mbjA0bAVsSptX+5e4aJrW+WW5ocDk8dbj5OoqZvM5h
	 XSViEnLemienolNu1eMAD7B79vIEPa+4dlqrgIVPlhVccWnGZFAe57/H7GrHbyI9j9zlA
	 585Y7Tj7pY5hdy3BWQkM/hWfubh8oJD7yl8eLWIRXjKk5hXYwbVFgtK1mY3+KTtThJu7+
	 CsK81gq7XM0K7yducBvewk0bKtHnqb4X/q1cZcVQHzisGt70jTh6RxqZyyJTMRru+htce
	 PGWl+8MZiqKhKGyNmqkvk29aaVsAC1AJd3ikQ7D7UTkX7LU30UClZvzV/cTftki9QFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9zCdctA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44062606A32D;
	Wed,  9 Dec 2026 11:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9zCdctA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800C81F0092B;
	Wed,  9 Dec 2026 11:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816597;
	bh=i+lAwW0Vm/pnFZtBLIYfjYxHFMd9Jpap2ZsyFaLVzKQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=c9zCdctAI/T46eF0T86ZIGvNvuyVGs3Fm028AFFi0IOckPp8Tkr0sWCLzOXpEFX4i
	 ze/4wOlWc4X7VbG1P6r9NohnZuwczNA7kTXE0KtCVrUnswdNA1jRfcxndD4u9finzS
	 oLdIzoDOTvicFBtidw5JxNnoBWmUIowc3TymQqItKA2UKIEuCPY7tXbS2Rg+AZkEqr
	 Pz4p01qadO5GyPgyiuUU9DCx5i7lGGebpnnO7B/hUhW1Qo3JizBn46WbaAq5f/9eFl
	 uShDWWoFJ0H++ry+lgigj3700U6XlC98a/AEBWpl8tRJHtJCoRERZRKRC02nqsq7cJ
	 ll4frcxYpS8xQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, sdf@fomichev.me, michal.swiatkowski@linux.intel.com,
 ajit.khaparde@broadcom.com, somnath.kotur@broadcom.com, dw@davidwei.uk,
 horms@kernel.org, gospo@broadcom.com
Subject: Re: [PATCH net 3/3] bnxt_en: Return XDP_TX fragments when freeing a
 TX ring
In-Reply-To: <179674845216.3148.13385347588182111157@kernel.org>
References: <20261207163704.3826223-4-bjorn@kernel.org>
 <179674845216.3148.13385347588182111157@kernel.org>
Date: Wed, 09 Dec 2026 12:43:14 +0100
Message-ID: <8733s6y90t.fsf@all.your.base.are.belong.to.us>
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

netdev-bot+sashiko@kernel.org writes:

> [Severity: Low]
>
> Does this Fixes: tag point at the right commit?

 No. The leak is on the TPH restart path, so I'll use fe96d717d38e.

> [Severity: Medium]
>
> Can NAPI still touch txr->tx_buf_ring while bnxt_free_one_tx_ring_skbs()
> walks it here?

Yes. synchronize_net() waits only for a poll that is already running,
and the skb walk had the same race before this patch.

The TX ring free has to stay before napi_disable_locked(), as the NAPI
handles its completion...


pw-bot: cr
