Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798735400;
	b=xmFO6rkv7N1+Bqg1qcU63u9VYg7OX+sgQKnGqkJtT1zGVuvob//NzuuzQzceVpCpMbIi
	 QGwiqWSZLre733MmyohYrLp8AT8RrvzN1D9AR1E/8XMDyd8hBpW5/9f9QjoB1iLdXqdW7
	 SA9Zs2l+gg+sQ+yaa8zFpbvm+9ycihtHrj4GkelIeS180w72OhVy4FV1zAENCdfgQ1Dqw
	 bpLvJ7Sq9LLsj0ubRlf4PSMz5YFoOXiskYIghTeo7VLXcoQvomzcQNMVwD/bV1gC0AUUQ
	 ybZnTOcxknef4/LFWLVoLhxNRuP7bDDEzQQ5i8GmA+14YYOBYwTBZVxPm3nqJdnga1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=agiuShlFKNsIvt5ndBCPhN066W3hmFMQL6x8q30uolA=;
	b=ZI017LoTwWOMJL4C6la7T19e06FZ5+wajhMxFQ+w10rVDCkSlh+hcOVhmBgO3lASFQfn
	 ELLnWyJnRZtelXZqRyNsU2eI0GBGppFr9ygMDlqwlQDbHaVThtlQiXnY1G/s/HW5Om3NP
	 pXHX/QLZUyY2GTiCXQp4/Gy5FNeYwjIm2DqP6Nx8rSJz7awYiPco/LcWKfy34X634d9os
	 R92Oi1Jb2E4v7yC7ry6eLpE2Qb4QmmS1CdcVYbpmL0FJzqINXxXTruEgsvWIrBvgQVtOj
	 CKA+5GH1v0Hv8oKTuDVEJGDUKosFaCM0vwch/qYVXq7Lmz+a69xtr/bYkqkUWQ5GB8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upuqippj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B02D606A31F
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 16:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B02D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upuqippj
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso3830339f8f.1
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 08:43:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798735399; cv=none;
        d=google.com; s=arc-20260327;
        b=h14JnwBrK3yeX9I+tRtaK0dy6M8PTGRlrruJcyq2HlJckNJVTKOOq1iO3uw7LtcZce
         ikYHR4mYySjohJbmB6O9B4IbDh/zEdCTUKzu8XdkjSCzfz5NkAq1iosgNGBrNVGLEdVH
         8n6VBXI53y8vuJ3hNW0GLKmL8Cu+qjDfiYB7KcGxo8T8n9DUJcow4oR3pIVdsf0zYaEw
         0+1IltdjUGzMseMjLiYe3xnaUn2XVjquUOEmf9Rsbz0H9b0Fw2JeMzfbQfMi7n4BXhBA
         V4Spob6qnrZYJ+h0lAgYCi3N0AxdtzCjzdPGhiStHToEEV/GkR02gmfCrSB48Ss/pfON
         hvOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=agiuShlFKNsIvt5ndBCPhN066W3hmFMQL6x8q30uolA=;
        fh=zvpWv4Mgoov5YSLrY7a9DjjB3gkYev+kPLMLwCUpGOU=;
        b=sQJ28ImAWGac+D5kEJ2GF3DQnYPGH60jYmLinVuXHyMB8nS2OWP6BBzlA9yRazcYve
         rt7GnzKPkI/nwi3sEG9JEjMYp2WF6wo+QVsH6OX8oP781J01MVt7TwDMdw3QC54Mxehx
         sIUwnEKXrOp5qL8IGq2qf8aXR0trdZgA2Zb2FqiBSrWLI+3GzmzpZ0HVpoCF3OlcwBBM
         VKDCp+QK/Q8XSAfp8zlEFXbgzcQjNhzLRgoNcgj7GcGlhGQPbfoirt/Sgw8IbAAk38wD
         CDc6gLEOkJfpiorUWRPuBrothFcUpwXlM4b+wtBRoMNhAPg6nQzlxwT3vSlz2kEkgF3F
         2pjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798735399; x=1799340199; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agiuShlFKNsIvt5ndBCPhN066W3hmFMQL6x8q30uolA=;
        b=UpuqippjF308pYl1Uuzo+gAR0yENjyMpn6eE3CebInqkxYRX6xNP2OVuCKtQYrEYtF
         pV2/6hO450jfI8Y9RCyDNtYgv7Yw7gQSt4mY2RiZNCwlA1IDyq1vJatwJzNbtDTNUdt8
         fBP6r3YDbOCi5vJiFWS4CjR8cxIiGw7wgdyRl83ZkZqOJVG//JBXCkEBXegWruJ/zXBb
         Oi19otN/ID99m8qMTcs1XDjnkbWuZn2GjZUYB5MFtvwGFxSeQKjCaerqF1JcGS2Z0bR9
         UZlvjpivsgnXh+ZB9VJoCjdMaRyc61WPRoN5wN1yDe3iOvcgvsQfzwDJ5fZ+rxX9z1od
         mSSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735399; x=1799340199;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=agiuShlFKNsIvt5ndBCPhN066W3hmFMQL6x8q30uolA=;
        b=ZdqXwwFbqD3vy5X+zMP5KPVC56jx7nlHHoBXOkqd6yApYD54bbIbiEZAIQ4JbBVoTz
         aurEjO0dZr4ceXiy0DaHXjrAMWLsHeeHn3DH+mrQFYUjcBPX6VrH2swhvbmYHR0o0TWC
         zFfrmIUiFAQSi1si9LQx0AqUrdyw5oDo7ugAV41yKo3CJ0MSf+MDqONlI9TJvltZdt2N
         AGehgkpLDMR674StdODc+r7TpY7lr4RcUsPll5tu/i3+DdWmJ0juYt0U6sLxh6WJjUyE
         c4VcJzpfSmgqgbSCBwK/xMaZVYeh1b2/oJGZbRQPTtAWWUi5yRl4pwPxlBgjfFrlHr6h
         KhHw==
X-Forwarded-Encrypted: i=1; AL+hErEgmYHO/xywMuz5Rjm+NNyEoSN9AEmYUI9jaLRCitZfe4g11GfIt0qMuJyO2BuQj2pUdiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa6G523yCCG/eexB13RNk5+ML74O407BfHDavrn8Ap/a/Upnmj
	LdmJSI/UfkTQWKgWDUq4wVYucaO9aVQfdp0LCW6+Z3KrWLX5xRAlMvxpVcz7sGCAcUEZ4n9+fFa
	zOXfIZltmwL/OmYqXXNJShDNGxFqiQFQ=
X-Gm-Gg: AZFdTZfFm/l6nVrUEe4rsYYNIhDeFYmufNR87JYrTbLUoiZZw1ZSNUrqWOZkLAILlUC
	0d+hQFVqMR/r78PDZkH6XgL2AF/PprquOZUpZD1q41tSc/XmPvGiYJfgfY80IdOsx2BsKkcionj
	J7xA23aPWFiqRgdt71jF/VQGYo78AGYKjacGwJi5XQ1E7YjPTSnFP11bShRVmrfzUAEfe8+H6Jk
	CKtDJT6XmnL6KURwmNcVAzS79rvo0XWEaZbM1Cqr2ng2IFVb4A+Fr21uZp+xrRZPI/RtGcDi4+w
	Iw50tqr1ljVtIYc3Y9k0uvrWZ/ccldexsZAgzWQ9WASAMxuvY+0/WxftUnqq8YhrJoq7J6gPLul
	uiX6PtvJeb3duo2SHDV41REPbdKenpCP6HTQwuPtiS3ImUvSJH32H4FuJ5fnOtM3SOu7bB9wF0B
	h0dL0ZTEfavAti
X-Received: by 2002:a05:6000:2881:b0:4ef:b417:8a8f with SMTP id
 ffacd0b85a97d-4f00dbfa333mr40893606f8f.56.1798735398777; Thu, 31 Dec 2026
 08:43:18 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231153734.410780-1-shirzady.1934@gmail.com> <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
In-Reply-To: <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
From: Nima Shirzady <shirzady.1934@gmail.com>
Date: Thu, 31 Dec 2026 20:13:07 +0330
X-Gm-Features: Aa3M54o8R6EIlrLeB34dERPbfkr6jvu1C0aZr1aRCCGwFcXPzHMQ8YGogfemDcY
Message-ID: <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before forwarding
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, bridge@lists.linux.dev, 
	netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 31, 2026 at 7:34 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> No, this is *NOT* a bridge bug! Sprinkling these orphans in various
> drivers is absolutely the wrong thing to do. BPF sk code has no place
> in the bridge whatsoever, this must be fixed at the root of the
> problem, go and fix it in bpf_sk_assign. You can check my bpf sk
> reference patchset, it can be augmented to fix this too.

Ok, the root fix belongs in bpf_sk_assign, not in the bridge. I'll drop
this patch, and I won't send the OvS/macvlan/nft ones either.
I'll read your sk reference series. Do you want me to try extending it
to cover this case, or are you handling the root fix there?
I have a KASAN reproducer for the bridge case. I can test your series
against it.
