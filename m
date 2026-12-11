Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796968826;
	b=x1PZPaPlbm+QiwSYneO4UV5G8VB68Yziptrpbt13KXb5N/z9DE8rFPjyDTgiejrSw0Z7
	 QzXu1XUk6gPQwCU1eW/MwqZIx1o9kG+I84M5VB04C7+GhiJpgcbRpO/1kOmecXUEQOVY8
	 hgrKFgYZDrbd0P9BLqvhLB6HRS0wUG8PuOLoro22JTXKl8cWzP/a2OUaDljz/pnTXWeL+
	 oNZB0kx7G1HOHesJmIyooM6t+YJrluKRfeJPse9DwD26RJSkjcBDoiotfIVWK4CVimSNp
	 P5VjGDTT0eE9YhZDVDKEpYC9Krs96zaJN1FXMueYGZfqbM9KO8sl76uPb0s3S4q/H9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UAmQnbOF25Rq4gFJsLn5RCmIp/yrHnfoPxUY8VYSDfI=;
	b=Vve/FPNZkPwITruClqoi3nzsYOPdbElVYevnCBz6/PRreELNhDdwUERrv/i3+LoJU5fp
	 e37B09OIudtW7BvfU870oCku9jGE3a8TwitCDZ/ClZHK7RDA8Q/LN1ORJ1k1PCRSBpPEv
	 K2U41LsOEEyBHxktHp0pT4YWHYty0/esAiiCVnX1SJPov1fzNy0TlfM50fui3tZsb+h0+
	 pavEUYSr15qpGAadSH6xYSmCtmSrk8ZOFHnYv0XXrlvh7kE87+MLYiXSIJ6UrMoWPZVQU
	 Hi6NjvRhoSoijSxeTWlngZz7WIbyL5o54kObhmTGIgFDfJTvEKsPCHnhzzS71EBVVNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsieX5vn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9446606A325
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 06:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9446606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsieX5vn
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so4805a12.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 22:00:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796968824; cv=none;
        d=google.com; s=arc-20260327;
        b=lpgSV7wOG3iK+ok2osKbesR2Fwpf3RMRG9ZXx65ciJHynkgz7wszozAg9j6y2dzFHo
         Ky5dKN4UrRhwF86whhxsIgeZrwLLXs3qLsQ22fx36PUH6UsyqVXXe4RCH2ZXOASuBpeu
         mf6fEmhVS2MiaRtyh8zvDem9ZB13+7B2LNU15NEjhtdhsV+QMiCNTJi8vp2Lj9bS1NnJ
         LL8uge4P4iwPcxBehU+l037t0NMGAJsTOylbelsYIqQrDVsOC3ddvdp1KoOtQAWUSo9w
         Nr5+Ei+Ctma+j6FMOKMh+ssOfHQskmHdOR9IaNqF5CpOQpTb2FeO1CJ3Wbky+5j8ZG80
         gKzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UAmQnbOF25Rq4gFJsLn5RCmIp/yrHnfoPxUY8VYSDfI=;
        fh=yN0Hy7V/uicbXsLHo2qYrO0CBw03WaP1s0PfXW8lzmw=;
        b=ltjSSD4aAGXgTizUk7F0yXDZZQHtDNn5f2SpMqN/5qq9JDqrdOcmQwDYOEyvMcUIWf
         bFF6E3xc7yGt9xJ5f1J6a4T9/vjPwCEkok7to7eQBOfDASux9o9Yp/kltnDi6KtshGSx
         MF4LoMl3nU6QkM/RJRkX6bwvoL+EHoFz8z5pg1mlofxy9cIkvwdSOw4Mp+QrclB+T0Lv
         hTG1Kzz4NOThDEDviEZxMO2tbzWu5j3RYEj2dUhCCps+fY5XLogQCPNAKQuCvJQvfRkT
         BCdarygaIvDoIvw0GLYy2t6delfMC5zIuQrYWuURC/X83CSpaIMmN400N0I/oN/LVq/3
         RjVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796968824; x=1797573624; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UAmQnbOF25Rq4gFJsLn5RCmIp/yrHnfoPxUY8VYSDfI=;
        b=MsieX5vnlR9rUBTMRH4pRpCpIZXfADeF2//bWEjAlBNopWTD2oI8uZy47cHfgtLQzg
         8d4XuOLtY5HR+ifowKcqSiWPStJQDNGnfiEhuIa8QXkQGDi1kAPcRsqX0KXIfEoijt6d
         WmJeo3U/zVNsv39ll8S5OCs7gyr6WRrLJtKAp3hE8EoVK6I8DdB3qx75l2m91hPJ+txZ
         CDfEck3W10NWnQ4fX78nqPCt0Ku3nJr8OIUgBCHuHsQ0Waa9737zEB512fB3+VRxDQSA
         a9qjtttJo88S6akYXT+74YP9axowupWFd4M7Ct0w2hnyuid/10A5zsEzBDnOa83W8+hT
         Bz7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968824; x=1797573624;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UAmQnbOF25Rq4gFJsLn5RCmIp/yrHnfoPxUY8VYSDfI=;
        b=apk2b9u87hivTBAnvwcZLOQ665KN1Hbcf8+3h5k6Mk7R1mp85HzXcp9UP9QRKxiyhG
         AMlFpyTBgKO6qkEdJ+GG1RQYkoXS0g7D7zzHNADX/NwL40eXSfbJrBTNYbqKmBIU2Zt2
         6UysTXQ8ytBHZWWv+KQOZr7n3AFCQg5ZsGxhxHFr8o+FemB9dUlF+Btr2YAQpLNHiWJY
         3ksYJ8o5yXawftBJIyiN2fjhoG76r4/DDcYiotjSG5KHgiCeq/oqs3EuAdUIjTvAFfz4
         wCBAQPWc7P4/qfAuUmAbmRgqt+QiYc7PdpvCB0XNt3ib1RULPJlRRLTdlJ6hzMdST8H4
         k9LA==
X-Forwarded-Encrypted: i=1; AL+hErE8cZYiIEGRPwyGey1W5a4Dq+8ybLjYae9i76393g2RbBEhpEDptLAnAil6m4g5yzrMIB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe2qNGu4pkxd7QMguOg4pFs5k4yECy3O/B9orHX+qCO4QiPFqc
	ZZ6ll/uXVUwUgtVTGE05hESe3jitGTslSXPcdWY+vOoPhr1eM2khHvaB3dPuxzzTdkCRgpD1phb
	5J1soyFKL91/+RYv/BdVC3uw3sttW1R1drdGlI4jT
X-Gm-Gg: AZFdTZfSzX450Xu95BJs0eVwTUG5HVACA1yRNdiCv+UCFCvkg9TnRo3LiwPGTFKj/h4
	elDlHNf5mpo1FDht0JgVsUNQmjhIGjq3pPsG9e+sgVoZKLLnScUiQ6M4ey34aMyMXcyxAU3rliP
	IgIzVwspr/UP1qzqPyXN2+cecOrlb+pPTCr/NbDAai9Y+1CQ/zLir10a6kXtzppPmOmR1Tk6JoX
	7DPF+42jUQ/CvjLSHunSy5TWqPNTk+2i7O9bMQRfWLTA71GI4+M6WABsvxxuMpz6/EueNUHP0J8
	8tJZTGK2KEjbkWYpKlhUWhjf/gw0GyG/GT9eKFAOmA6bZeMFe91gBDc3Yxf5ba2WbKkLtSzhL+G
	dimyfhgtjqd64i70OQBIEcUZfFZ0itERTBeFyJmP1TAghR5Ww+gUyPCsqd+Oixp6Xg1MInxHI6s
	mN2TZ9fK47OJPAO4Ui5g==
X-Received: by 2002:a05:6402:cc02:b0:6c1:ea17:60f1 with SMTP id
 4fb4d7f45d1cf-6c22f24a571mr2646a12.17.1796968823585; Thu, 10 Dec 2026
 22:00:23 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <f38ba057d5684bed667334d5880835d9f1335ad3.1796769075.git.tavip@google.com>
 <CAHS8izNJY6_Z1XNc1+FYZZ2goNj7Vo1XA-EZREGS8tD1phbc0A@mail.gmail.com>
In-Reply-To: <CAHS8izNJY6_Z1XNc1+FYZZ2goNj7Vo1XA-EZREGS8tD1phbc0A@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Thu, 10 Dec 2026 22:00:10 -0800
X-Gm-Features: Aa3M54qGys5NgD4nU1JNNRCAIR38lpNjBbLVh2RCNFKNWPMnAR8yjoWbp0NsnLQ
Message-ID: <CAGWr4cQiKyZDzQaOR7epjyWUzSbxEZ3sNUXWAc+C50P7-6cnJg@mail.gmail.com>
Subject: Re: [PATCH net v3 5/8] net: skbuff, skmsg, strparser: reject
 unreadable frags
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026 at 12:52 PM Mina Almasry <almasrymina@google.com> wrote:
>
> AFAICT we need to design something here. AFAIU, if readability varies
> between skb and skb->frag_list member, that means that flow steering
> was reconfigured mid-skb? If so, we could call that an invalid use
> case, and drop ip frags such that skb->unreadable represents all the
> skbs in skb->frag_list. That's one design. We could think of others,
> but I don't think we can walk all of skb->frag_list like this
> everytime we need to check readability.

I agree, a single skb->unreadable invariant for the whole skb->frag_list
seems like a clean design.

Dropping mismatched IP fragments in inet_frag_queue_insert() (4/8) and
rejecting mismatched appends in strp_recv() keeps skb->unreadable
uniform across frag_list, so skb_send_sock_readable() goes away
completely and __skb_send_sock() simplifies to:

    if (unlikely(!skb_frags_readable(skb)) && offset + len > skb_headlen(skb))
        return -EFAULT;

I'll update v4 with this.
