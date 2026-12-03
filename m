Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270341;
	b=yD8+LJCDcphrXqpidOBHqoL1g/b5nfiXEeQd50PcV6ulIcsICZbdKD3Usocqn+67KT6K
	 3tccnTL7vd/w8pF3ZjVAFLwA6oBr2OWwBEdQr26A3TWJlaqmQV7y0BzqPYLtOAmaZTihO
	 QfUibyo0Cwb26nysSmaiAn8YDME6iy/4H3aFNFbJ1zTicue/TxB2Pm3ay2KHHzpsSAiLe
	 NEvoBVza8upjeyHgsIQyF/TFcCnWNfP7d3qe5JQ2id4BmM2imO2+o8172c+ACKiZhPoIN
	 r/p7LcnkCV6WHHjs+NjLw0cDhyyfvN9fheWDgYYmcaEz8l9IrZ4GCwOgIDMkqvTKSIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=Pkg2LdJv7FcWs6MWbGopLBQkXtHcxc+SQ+DbC2K76WM=;
	b=0Z502ryahBDo68VUceU3qf79yB9f4DgzTLcgCiEG4BAMQnWOy2fnzH4SV+fjd5dg0rJt
	 7Gq3QVUUQ7uiEC5qb96GrJg48nyTGMIYMq6BIuqqrvS6tsp63gqKESo1hKZpLg/s8DDtc
	 3GKkGbDyR/Dh3CSdLdgtxovjsUn+2v+qy1vOq6Vv3bP+a7PLSKOa77v1U1dwmWyA0ZePf
	 kGgcMEKoPUnatqhKe6GEzYafnf5Ljcu2zsF/AnbNkpdslx4Q61xhwXijGD8/FYzaNVpzT
	 jx9HVTX2h0/3lhGiVv39gR7JCnoUeL0yJgsH+MHb2l7IOeSFIgeBckG6ocVg+aD7NcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XzZ9uLQa;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420B3606A332
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 03:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 420B3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XzZ9uLQa
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso9585025a91.2
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 19:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796270340; x=1796875140; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pkg2LdJv7FcWs6MWbGopLBQkXtHcxc+SQ+DbC2K76WM=;
        b=XzZ9uLQaLRfACJFrsU72ZbLyqRAuqEN9F72XZSrhBln0ynrE/dJSBUrJj7+k7vWss9
         QWzPH0s3z5zOVat11v7AWG7/aaMacFhs0Oi1SILqrZVUbrbo54iEWgaAE50XmcQSUJlr
         Gw5FeA9pgxLCkYhlw58NPiwt0iaUFwJHp8Gn/QCEW+40eTwPr/IEC40iwbP0aCgo4RrC
         AhoyFC7dHAIxF84/O7YBQAEI917BSGlesHq9ETE/AcL9h2XNrkWoH62oC+3YkDkAytcE
         Kz8xutvuYG5MWuOf0GkLXGJBrlmxf8vULPwKTwHIBjeM5lLRMl4F8IRtBcGwhFus5WzA
         +Row==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796270340; x=1796875140;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pkg2LdJv7FcWs6MWbGopLBQkXtHcxc+SQ+DbC2K76WM=;
        b=1aQRQXnQqRngXJgrpUwjBhXp6SoU21iWU9nluTI5NuonEcPDBD+653z5yn8C0DhIZP
         +C7MIY30sZqY65FaoM+JdhQtbzNLGsPkMSjKQfwz8jWYFDOg/3FH6bCi6qWWQ8ZOIUeD
         lFNOCQuTPTH3tK7iyyGk/2ky0q97DQWSFOZDwl0TIkkek+MT16mrXqi9rna+JWKyU6GZ
         5sHFubLiuhiABRGIkN/p6txDL0Yi5H5M7UsfWWCji3KHbrBtkxMKJmO/rOP7+PB7X0IO
         Hr6RY5MzBWuffzmWfXU13BuPYjDKsY/cwm6JKYbLkwYMxYNOEoTaCY2qGkzMzoAJ7KKl
         JXMw==
X-Forwarded-Encrypted: i=1; AL+hErFecEcHCCw/n77A0t5PRIcX0lupI++KcMJgc5PNJkuS09CW/0kYXF3iJRNJx3iQKRNEqck=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tejappu3P4I3YkhgM87ScbKXjY4BuwHoFxVz0FCmJDML06zeJ
	dC8GM597RcLqC7NBudDjkYdhfEa+2z70AjkPX+xZy+8MBfwPCecnkSl9cn7UNQ==
X-Gm-Gg: AZFdTZdTEeoPbN5U9TNLUYOAcXJzYs0LSg5UxjRThlPzxkSSW8a9k4tlt24+NPrr4As
	WkAzMSWj7MQKOhzKz90fnTWCxNQNuH317kswytZuNIpDJorHAaGycKAm0Wosu2NM/EhK0mVHXyH
	8iwJ9LV5aWCFqXErhgX7TpwSp/vzYmMdkFkUBAvEeVbhIXw6xWaoGxSBhH13XrObJWwKOQdfLZE
	0PIi4TCTjO/r1BzbOVREkSh/+HJSWAKykJnD8yV9au4HFuYCUZ26NonW7rgxoSiEhJTVlZa0XXX
	R86TT0D1iJk2KvqR8uovTUp5Uv2xqRhvYopua8z34Lih6J5e8GQ/0Sq7AMqbdPhGyOfxUmIJ2fs
	dOjQEy/dXIlJiLfxug19EIYFJclJu7qF1cyCI6WjKt4hCDYUK74sClofur/pKXaVawJp2EnO4D5
	Wwz6Q6guCe77zrg9B+DkSjIuvotgR1fljR4NEgBjDtnzaRaLq/9mBT3O5hOd1Pcb81pEUK1MSiD
	PdzuALVXPfq88ovrAx5r2IG8pgcwOIrGN6GHPejX83j4ug0z0zjxj56fW/gclox/0go6oU8sR6A
	9+c6K/fwRjl1LHGxRTlOvN3lJjcxzCTRvp6VwG2eJQ0vlY+WJhJ+3TtA2rKzuLfwXbQoihyBmh5
	OiRVdkKZ9UT81ZOp0mcSzDrtqKS+ruh6BcuoFRbQg0Iz+SFckI7EtvBM=
X-Received: by 2002:a17:90b:2f8c:b0:3b4:10c3:c1b6 with SMTP id 98e67ed59e1d1-3b41c9286acmr44076364a91.25.1796270340115;
        Wed, 02 Dec 2026 19:59:00 -0800 (PST)
Received: from localhost ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm2146458a91.7.2026.12.02.19.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 19:58:59 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 03:58:59 +0000
Message-Id: <DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com>
Cc: <netdev@vger.kernel.org>, <daniel@iogearbox.net>,
 <martin.lau@linux.dev>, <john.fastabend@gmail.com>, <sdf@fomichev.me>
Subject: Re: [PATCH bpf] bpf: Check and set TCP congestion control from the
 same name
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Paul Moses" <p@1g4.org>, <bpf@vger.kernel.org>
In-Reply-To: <20261130065659.621451-1-p@1g4.org>
References: <20261130065659.621451-1-p@1g4.org>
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

On Sun, Nov 29, 2026 at 10:57 PM Paul Moses <p@1g4.org> wrote:
> BUG: KASAN: invalid-free in tcp_cdg_release+0x38/0xac

A route with "congctl cdg" gives the same splat without a race.
tcp_ca_dst_init() replaces icsk_ca_ops and keeps the state of the old cc:

		bpf_module_put(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner);
		icsk->icsk_ca_dst_locked = tcp_ca_dst_locked(dst);
		WRITE_ONCE(icsk->icsk_ca_ops, ca);

icsk_ca_priv[2] is ca->gradients in cdg.
With TCP_FASTOPEN_CONNECT and TCP_FASTOPEN_NO_COOKIE:

  connect()              TCP_SYN_SENT, tcp_connect() is deferred
  setsockopt("bpf_cc")   ->init() sets icsk_ca_priv[2] = X
                         icsk_ca_initialized = 1
  write()                tcp_ca_dst_init() sets icsk_ca_ops = cdg
  SYN-ACK                tcp_init_transfer() skips tcp_cdg_init()
  close()                tcp_cdg_release() does kfree(X)

tcp_ca_openreq_child() doesn't clear icsk_ca_priv either.
bpf_cc->set_state() can write it in tcp_disconnect() before listen().
The child gets a copy and tcp_cdg_init() doesn't reset ca->tail.
With tail == 255 tcp_cdg_grad() writes past the end of ca->gradients.

Both should reset icsk_ca_priv and icsk_ca_initialized like
tcp_reinit_congestion_control() does.

pw-bot: cr
