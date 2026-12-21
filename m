Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864536;
	b=X3X+3orDGOnx/3OLqihJbWbr7w9iB+06r2fdsmFbzuZrN+TEaSqUgLRG1/RyZK2CX/+4
	 FFj+bMVUul6eDx7E6/+qlI7jp7NTO9Rd59kX31sumTgKtR3eK7GvW8kjxN8fRA5NKfgJK
	 9y/ylQ2GlRXL9hzsSIeN/jP9s1inBqT79otHqAhfOBC10uG86e86ZH8TguTJXJyvkyJrY
	 zLsynQ4Ca3l1SJQqEuS0G4jjlM/OQryuIpCdB9xTjf59vWDluc9BcRw9QjgluzHgnyEss
	 7KiscFojWvanlRbEaQRNb/K/OfzJWIT0VZIdXoh3uHnN7w8+xqM/G3ntS0isb0RyAaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864536;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MamC4NG0SSyMvVZlY8lWtnR+/XDXAsnH5PakCtW0Dkc=;
	b=xiyuz4eSAuBS4WTKEAUKwJIJHYWjMefqg4SAokTtbCLXXitemljyDtVKWygBRLHnVPJr
	 mXkIkC6C/bocIxmTANtLMEwcG20890DdwYA4L5kylxSICKKqg9oVEItewJZr2iP4A5CHE
	 otT70Af1jcxJ9XQIWbTG9c/zl1eIuxDR/d6H/k96sLzwQyPWASSaarD59DR2VWmZto/C7
	 njBgQjA8ko1feOzy+M10Dk8wuQ9bQ7rc0aJrPFk6r56ag/LIKFIT7hJs7L0aOkpaYi3OE
	 3f5cf7+/rY6Zi/+z/SdiD2I6z01KdqTvKgXJwhDdZcSIMj5aS2xHz7h6IzWPP7IFeXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkNCPtAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33ED9606A31A;
	Mon, 21 Dec 2026 14:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkNCPtAv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59DD21F000DA;
	Mon, 21 Dec 2026 14:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864535;
	bh=MamC4NG0SSyMvVZlY8lWtnR+/XDXAsnH5PakCtW0Dkc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HkNCPtAvP0TvfYn2++XFUiQmJXuEYaBtnxKzcJOArnfVuWWqdVpM4YkjwpJ+RaEpm
	 Fr3XHnbjXSSC0ulyaKsDHG2bsEAkJ95pVvvFJtrho3fuO8Q187/OlkDwGAC9YAwDkJ
	 nccY+qze5V7pg7+gWzXSIezkOfH5+/9omU0JROrlVI9UOOHxv+Vr6SOvnLLBJ8Q8rz
	 Vb5POdzjA5Ifz4him121zAg+GvTXY4Flfc0Dq4EZ2SoY7Nt49pjYp49LN8EbapiZ4f
	 AuoecrBjMPzpzj3ZzbkomUclh4lN+wYTpZkB78y+ViHVjFSUXVULbaCy9aznbgs5nN
	 ksELE46Qgb/Xg==
From: Jesper Dangaard Brouer <hawk@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Jesper Dangaard Brouer <hawk@kernel.org>,
	netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	tianyi.gao@linux.dev,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	kernel-team@cloudflare.com,
	simon.schippers@tu-dortmund.de,
	j.koeppeler@tu-berlin.de,
	toshiaki.makita1@gmail.com,
	mkroemeke@cloudflare.com,
	matt@readmodwrite.com,
	alex.austin@amd.com,
	andy.moreton@amd.com,
	linux-net-drivers@amd.com,
	ecree.xilinx@gmail.com,
	habetsm.xilinx@gmail.com,
	ihuguet@redhat.com
Subject: Re: [PATCH net-next v2 5/5] veth: enable dev_watchdog and recover stalled peer NAPI
Date: Mon, 21 Dec 2026 15:48:46 +0100
Message-ID: <20261221144846.262427-1-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219182059.7eb7bc79@kernel.org>
References: <20261219182059.7eb7bc79@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 19 Dec 2026 18:20:59 -0800, Jakub Kicinski wrote:
> On Fri, 18 Dec 2026 14:19:18 +0100 Jesper Dangaard Brouer wrote:
> > +	xoff = READ_ONCE(txq->state) & QUEUE_STATE_ANY_XOFF;
>
> netif_xmit_stopped() ?
> You can toss the READ_ONCE in the helper if that's why
> you open code

This series assumed that the veth BQL series would be applied first. I
tested it on top of BQL v10. With BQL, two bits can stop the queue:
DRV_XOFF when the ring is full, and STACK_XOFF from BQL. The xoff value
tells them apart.

netif_xmit_stopped() would not help here. dev_watchdog() only times out
a queue that netif_xmit_stopped() reports as stopped, so it would always
return true. That is why I open code it. READ_ONCE is not the reason.

Without BQL, xoff is always DRV_XOFF, so I will drop it in v3. I will
add it back when BQL is applied, where STACK_XOFF can happen.

> > +			if (!(napi_state & NAPIF_STATE_SCHED))
> > +				veth_napi_schedule(rq);
>
> Why are you checking _SCHED? You want to avoid MISSED?
> Timer fired things must already be bad, I don't think MISSED matters

Agreed, the check is not needed anymore. I added it after a local
Sashiko review of an earlier version. Since v2 the handler uses
veth_napi_schedule() from commit d8dc2869c0cb ("veth: order
rx_notify_masked store in the veth_poll() re-arm path"), and the check
no longer protects anything. In v3 I will drop it and always call
veth_napi_schedule(). If NAPI is already scheduled, that only sets
MISSED, which costs one extra poll.

> I'll apply other patches.

Thanks for applying patches 1-4. I will send v3 of this patch when
net-next opens again. I will also go through the Sashiko review of
this patch for v3.

This watchdog has run in our production kernel since October 2025. It
found two of the lost wakeups listed in the commit message: the race
fixed by commit 5442a9da6978 ("veth: more robust handing of race to
avoid txq getting stuck"), and the ARM64 barrier bug fixed by commit
3eebbf8fa996 ("veth: order rx_notify_masked store before
__napi_schedule()"). I would like other veth users to have the same
safety net.

--Jesper
