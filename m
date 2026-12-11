Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958021;
	b=K+tjgg3IGRsEgcjnLhwASN4I/9cr19Djy1NAihHAEGqyHNmvxJxeScoquOhkjS21/U0u
	 2yF7LWRDhauhvLvEWzerYvuVBjyE6PfMjlIJHcv1NN8lep2akIUaObpRgQbp7K7EHlOlG
	 2wXb2/Mf/KnQWLZGmlqrSsfpJ1kf9YuPJPWbPnBZQk162EJlCZagziXxdtqQ6lgRkDQx/
	 r5QnXg4WewUJ32EPPUjEkzcfoTFs2DM+0JjiWFE2QjNgNXOxhIx6gY6cxOeVHeSIQIjMq
	 e3bLENUhgVdUuJ7w4hmaGlCsxWbxFGgVrrZOZgDJwGxgoO9B0vtTqJChrNMAM4DT54w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=e4qH6F56fiJuCXLTU+b/qeM9q7VtVf4CLLy9RlnDfZE=;
	b=CDK9urdU7lcCRu1p3JCPz5uz5tq3g2wOHZP5R+iygmsABg/azFNQ2SVCpVLtX8QWpDsC
	 bMqwSOq9OA4VIIZsHiO9Lwdw4aLs4Jz5YiLopAPaAkqlzpQCPqn8O+cO1ZwiiM0i3zgml
	 aYHAvhCftTyukQN/THXR+urwi02iM3Ijaq1Plh7jiXjw37tjvES2lM81W2u0WOX2RSf8V
	 A/rWIiEMwMIIIw5aSF/O66v9wKWP91V5tkUtUh0oCfjhiJDiRXqU2Rpc5r19ddCIcMOBT
	 PPnmBnPPT5Awx+FNJdnfth4AZfWdQvFljtUctZRMXQeSBFt4f4tIeDI7vs0n8y5ZDGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbJ1Kdl0;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023F4606C2AD
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 03:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 023F4606C2AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbJ1Kdl0
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9906a5410f5so202099241.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 19:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958020; x=1797562820; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e4qH6F56fiJuCXLTU+b/qeM9q7VtVf4CLLy9RlnDfZE=;
        b=hbJ1Kdl0qTLEpNSbMb/DgIuvqxnB2CD9SzBup6ThsqBNeDBKYZ6RGK6P0sqmGPBV4J
         Bu756KVqO/iQuZZgvGE0zhiG3NVSDB49IV48LB3JxvrT2jfXVx8F4OGuzBSAmubJhc3C
         dcR/h/tEVoQ2IXX2B6bdl/V/VOSG21AX5I5n5fvOgNLTAGaA1u62yW6qpAY9gOIp91Dq
         B129FZ09d+SzEEnBpGwU1EVtMNMbjsh2JbE7aXRD0DsiRGoBbmAuK6RUR6QW1G7RfIe/
         qDzhov/5HPr49+k1EJ7I371M+RxAV2nOt93UDqvqQrJ016DhnA1E0vebsXGvAoKFGKaG
         D7TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958020; x=1797562820;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e4qH6F56fiJuCXLTU+b/qeM9q7VtVf4CLLy9RlnDfZE=;
        b=UVhBfTV/CFPgFwmPZtjzIzLbADnuq1R9mFWG5ESepyJTLMwY5K3tcF3Vmb0yXlrOap
         0wntyL9xjYqv9V4xG26FbNer/b/U9rWtOs7LhTja6+Ffm8PiXppQElZd/WDZ9mXSRtrj
         37ri0ZG1YEhvF3DfEirZaMqOBLL5GwFQUZOWt4UF9/dhTdruNVks9QDO+V3ZhCVBYGKH
         FqG3XStt4EnLq5diLFmVfK9Nj8/zkUiElfXQi2bVQbXLWwhlPJMJ5hJf5iIavFBxXqiw
         UHocucfVqfzayOwMvF0ZkFeSktf1ulRf5nZKFtoSdOW6ZXlJ/azvTilxxIS/lXpO3+w7
         HcCA==
X-Forwarded-Encrypted: i=1; AL+hErF9fTd9V2vZa4j+saJ9Cl5IlkiZSEz4G9ZyXm2Te1Yprl4sh85Mei0XbCYwEgqr3DVzWTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF826CfJTQRHUBJilxix37CFJLxjQCXp3M98U0cIAngjQuvNoPa
	wWbB167ApICQguwar+sgXGXdNyVXHObrIXNesDnLrphtNmmwji6AjwJy
X-Gm-Gg: AZFdTZfHJ1hm6mf7gJoO7a7TnOv+Lvaf9YLlyA4Ys9KevK971DtawNkOJyHvNZaau0p
	dtsLgaZ7hyTQ3intMyZ+WSKGTOW1JFqPe/8uXTkxocIWPV9zWWLu0nYrvenwcrVbcUiAGjg0qFL
	yUk6Y4vgOLZRMCBS6X5JUO0K0+xfikrEGoD760DWIOdQuEH6OKnu5gPSXjpOYdtwC82VaaO+oCq
	G7uuYgFHfeZfShp5nDwezPDugoB9TEx+JQVAFN2Fjhb2pW3PfK+sEovJi+LHeOyFHicHMVjicwh
	/+Xeb64l55Fr7mBLI2ejOo2lhLI0QTXhkYCyLX7zBqdO5jIFhBIk/DDyom/AtQKFWow3lsZc5Jl
	OiZl5AA8dYqj5rW8yotFTAyl02MqI1c9bnPXmjkyk66Y+2qvM80fFp5PZOYRft0zsrwq1e32pbd
	IzbyIDvSmxM2bFfJ+NMzmugR9jZ68FZ/Q3SiO+ENCfxQBfmjQvawlBasEkn9BLXG8I/hnoka4jp
	HRVMjurLHupffsXqUrDSZtQCOySkpYdm1ZWw4WTUeczrybGL22XH3Bg/NI0owonyfSWRQjc9DH/
	OFNKQAcJfCWgO51bT5ecYPmF0NYYNSAsUcjHS96EfRFTb73Uf9NwQDoXaHu1j9tB99VHZEsF9Al
	VUN+z6cnrI4xcw1brNalo5HGKx8MpFiIvTQ==
X-Received: by 2002:a05:6102:3911:b0:7db:383a:a9ae with SMTP id ada2fe7eead31-7db77caf211mr228415137.15.1796958019853;
        Thu, 10 Dec 2026 19:00:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2a5ea3sm514643241.4.2026.12.10.19.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 19:00:06 -0800
Message-Id: <DNHKG7Q32UAV.2AVQY7VF8PENC@gmail.com>
Cc: <netdev@vger.kernel.org>, <bpf@vger.kernel.org>
Subject: Re: [PATCH v2 2/3] bpf, sockmap: Fix recvmsg() stall on an empty
 UDP datagram
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Feng Yang" <yangfeng59949@163.com>, <john.fastabend@gmail.com>,
 <jakub@cloudflare.com>, <jiayuan.chen@linux.dev>, <davem@davemloft.net>,
 <edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
 <willemb@google.com>, <horms@kernel.org>, <cong.wang@bytedance.com>
In-Reply-To: <20261210080717.714793-3-yangfeng59949@163.com>
References: <20261210080717.714793-1-yangfeng59949@163.com> <20261210080717.714793-3-yangfeng59949@163.com>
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

On Thu, Dec 10, 2026 at 04:07 PM Feng Yang <yangfeng59949@163.com> wrote:
> Consume the empty message in udp_bpf_recvmsg() and report it as a zero
> length read, the way udp_recvmsg() does. MSG_PEEK leaves it queued.

No. This covers UDP only.
recv() on AF_UNIX and TCP sockets still stalls on an empty sk_msg.

sockmap is unfixable. I asked for a patch to disable it:
https://lore.kernel.org/bpf/DNATQZRSALHZ.3VEYGIOVIMDFN@gmail.com/

For UDP the verdict prog can avoid both stalls today:

  if (!skb->len)
          return SK_DROP;

pw-bot: cr
