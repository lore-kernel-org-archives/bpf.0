Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703865;
	b=J9YK4HiWuybyuX60oRY/uH8r2K2SgRsx4812c23FBH5XDxSCuyy8tlx/cVH1yhORFA9m
	 Jbgr9+r3s9WCNNn0DptaHPncjA1uLm2CozecVSv87exCV1WBk5IRSAKw1/3T8rOjEHR0e
	 f5Mn9sd+PtbbCUDgi+Wc9yjq2K22eGZAO8liYpUh7WJUdBMRBs87EH86jmYIDMuKkDR2a
	 m/M4qfUPAHQSb1UMOJVmJWOOJctXDrwT0Hu3AWOr3boszVBYYCe0Mb7hNMH6r5rMasclz
	 7jZ21nkP85w1OW30SCw57jk7HMTQ+HgyjRyrCTQ+tmMgiwlNj43Zix8JihQqzPLzu/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=TJQYG0EKmaWv6vSl7dile1D3qj9bCyAkz0NAMiF63VE=;
	b=jId+pSW6hzazAFeOiWcj9hqC2CMZC/xFW6hNhHjEoKRvuPqKGcSrghq3StgIIyoKItGd
	 JZ0UlT0jco/xTVpwW6ukYMBJ7+6I8d9qyOoXqSqRg7B165drCj1j7Jqf1sY20YafK5uI1
	 Gu3EQ3AwgjQ1XEF4zN7PWLHs53p2bEizDurAmJ21Ma/83I6tiDkaeuQLji5FMr4IGI6gc
	 MjkdyTXOCSa7eXKe1P2IirKIbYYFSMQsuSb2+B8c0OuMV7j8D9bRVGO2WHsb71x54nNOY
	 Ed67+PgM9l7YI2ZYiPgFjhy0ijrh54/wnNZEN2ewnsr0NG5tq04Ahp8vxNEJq9JUolg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2L+WYrU;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B23606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 04:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B23606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2L+WYrU
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1857300a91.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 20:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703865; x=1797308665; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJQYG0EKmaWv6vSl7dile1D3qj9bCyAkz0NAMiF63VE=;
        b=g2L+WYrUSJABZVjtroNrPJvGSyrsK9ICkONN825S0FUbWVtL4nen2L6FDFR93ZC4K2
         51J/V9teXJZnEN78z2kjE4Ds2wl2/5zG+fxrnh1avoOOlN/Aw1Ft/s9KFzXn1a6H2XLB
         UrjVMotcK0DLyUyyWyr0/vJrJjhWsnZFwKKMrBknAOwI3gjY4PQOoZSLrpUo5P4G4LyP
         t2zpPnH7GH7eXH/vFIj4LfPtKY6SCQdVmRlfPXxNe8LDhmsR8DvShnT7+QH9MK8w9VnX
         c9E/ZdSrDKRJkwJDFw4my07CMNnNbixhXf+sfY5zCCPDjiomTz0upFwJPrxFhCgX10u0
         wbXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703865; x=1797308665;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJQYG0EKmaWv6vSl7dile1D3qj9bCyAkz0NAMiF63VE=;
        b=L0Zzbk1pRk2lrJv8zKbnqGSyZxGCAB3xly3N9mZuF8FBL14zqE7SL5eF1I9VkzYEQe
         5mhGubO+TY9netV5P2msRmeug6ETkey9kveeDyRIG1NxBm3ZeIqx2efKO7ujhPzM1IKS
         Fiiev5WtMMj3alBbo4ASuVNWESuBpzCubaMm9S70BI/Icw4/qMxJk/99LD69cGRPQ+Ba
         1DCNYgPcIwwQjSl78rvRSJsXlqrqSY/p/KWNnKxUbyxzZPfqZdSwohSeQy4PGWBZufnJ
         sKCNO+4TSxTGEaI+LHspesDy/Ca04dY5oRm/vFiSAcdwxAG2FvB/C6LVHO2nDj/Y8wK3
         oKMQ==
X-Forwarded-Encrypted: i=1; AL+hErFSQ9RieMso00WU8NqxmNVYX4YS5KWFrXsm7DasFjVx9ZzuoJ9nQHfX2LP5KISI64BU4F4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFnPqNaQXaavBpFXGmID8V0u5nGfdRb39/MtrUw9hRo95S1RJU
	HJ+PmQxwuXzHBkgESbpNJM5gF85PQ4cefm8WDxYMcVqMTH5Mfxj9ckUM
X-Gm-Gg: AZFdTZcvex8CG48/IaeVsZxdn67sYQOLFFfDSiikZxPPdKQUMQr76vV9xUB2PpEoo30
	6LYPtZr9MrdK75S/IBZuSqKRQzlUoa9KSteQlTgDlO/G3JZZOXa5qFIQH5fovqRDp+6Fskf/Ak0
	dCWjmlDXBvuHN0M2j2tKJPpmpBAl1CZPeVcIxv1Qr9q2NZSBWXLnNNlReP2zmTmMnxfYBeoTUuT
	b4GyUOo7OZEHxmkYJMvCLtx7U+rbaEW6i2l0RRtaCgSjhKY7J00S03TlxS1xjpllDwBCU57XOxu
	qPnrCVgYx5EdvLZd6Y4FbHsYivxKBfN1SquLf04fBlcI4MR6wB9JhjbN8p0VAbnNbF6MzVXI42w
	PX4SzE5U5Rzpt6eGl3FMjvaKkZbhYkV37+7Nvx1hfMGuppCrLlZ7LUwrzgq1H4eQoGt+LTwVYKH
	mnEOm106rSLVYnNpBktfTSKNgSwOs+u6Qf8N9T4EFxGDcfGDCBomXkB7uHGn5sM8kxrG33HIE3c
	2wARpetXW0hG+wlGcgH/ifssqJu353+yuNgka3iM+75EJtkC9vmIWHG309Fvs53fnsDVY1qhuU8
	A2sxEC7AoxVGtpX5HWu52LKTpSUTr9lU+GsUE1poI/UODwB50XYovucAjICkNmEQEJa63X1hFKK
	p/lpHlDtvlgnivmWfp4tQElIusqJn5qp5zNc=
X-Received: by 2002:a17:90b:4c4d:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b5e067c394mr11744895a91.60.1796703864586;
        Mon, 07 Dec 2026 20:24:24 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8dfesm1987225a91.9.2026.12.07.20.24.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:24:24 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:24:23 +0000
Message-Id: <DNF2D48577GJ.F9PR4C2036BP@gmail.com>
Cc: <eddyz87@gmail.com>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
 <john.fastabend@gmail.com>, <sdf@fomichev.me>, <davem@davemloft.net>,
 <edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
 <willemb@google.com>, <horms@kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf v2] bpf: Restore transport_header from csum_start
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <bpf@vger.kernel.org>, <netdev@vger.kernel.org>
In-Reply-To: <20261207213431.15950-1-mason@kernel.org>
References: <20261207213431.15950-1-mason@kernel.org>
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

On Mon, Dec 07, 2026 at 01:40 PM Chris Mason <mason@kernel.org> wrote:
> GSO packets are dropped on redirect if a BPF program has removed part of
> their TCP header and put it back.

Looks like this is just a broken prog that doesn't crash the kernel,
so I don't think we need this patch.

> Two kinds of programs that work today can break.  If one removes TCP options for
> good and then adds bytes behind the IP header, its packets can be dropped.  If
> one puts the IP header back and then cuts the packet in front of the TCP header,
> bpf_skb_change_tail() returns -EINVAL.

So the patch "fixes" one odd prog, for a part of its packets, and breaks two:

  prog                                     today    with the patch
  ---------------------------------------  -------  --------------
  cut TCP header bytes, add them back      dropped  ok
  same, not CHECKSUM_PARTIAL or a tunnel   dropped  dropped
  strip TCP options, add bytes at off      ok       can be dropped
  add the IP header back, cut the tail     ok       -EINVAL

pw-bot: cr
