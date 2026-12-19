Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666501;
	b=gZGzGsWjJEPNwV2JeORD0Yzf3ttWv7DXnd3995zGLpm+FbJetAoBN2cfN9Mrec/Ngdar
	 UMW/fXzgE/k8FCeyE7TT+4OWQ9UlOUmNvx736NavtShKhGK4ybTBqLtEPCTUIy0IS2XW9
	 loUa0ZPHQDHWiDjp4cFjLXGW33FWdpRXiFelDxS8EuAotvbSkur7naIIuGOp+3jhIl1y3
	 8iRf7iX4ACxXOtapgVsaPGp1g9pyqIkU4ggTc+awL/vb68j55RYr0cL5QYN+2AWioCpqE
	 57MwhyCbB7Cg4XF6LWv2+0HtvZOtAj4gOlVqyfgCcFwfXeK4+XHC0Ep5yrdkqqmxImw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zc2sMgEGA5jyHd/SyDrJFgvNTEu6Rv2YcwkKPoMdIX8=;
	b=D6OB3mAFc2hLb6Lr/dZAQdTlhzxY6YYSdft6Mw5Q66lpKpwRNryCOJL1F+ppdL9l0VdE
	 9S1zkVWVzCGvuxCRuJuYUWMTKASqD1WiT5ioRclV5wwhTcMDYF3E6IQCmL6rZdOl9QCmB
	 N8jY6tRJxfOeszXJe1Kv5MKdrVv9p4N2q9ySyy1NqcrBcG9+DnphIzxn1zCIWcYd3eeLZ
	 YmyBYEz4IGogv7XN6yG/eaZ/2MS+drShfgRSEmpC68+6fUtiEYqqjm6UuUdrSYaZH+vxm
	 edK/Vc218WRDo4YT6WPva19UONPZCaXbfA6QqlT7QUFVw7r3wb+Jj4jK/VqtgNwlMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Ic9HWTf0;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B48606A331
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 07:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B48606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Ic9HWTf0
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1838727f8f.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 23:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797666494; x=1798271294; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zc2sMgEGA5jyHd/SyDrJFgvNTEu6Rv2YcwkKPoMdIX8=;
        b=Ic9HWTf0K7Lql04HRnrOnu61p9hhAIbAvCYPbHX+0ZQd2WBoVSa5QinYhsQFUt+ABn
         tzxtTIfZ8+jmQ6LtrRwa91dGfHHk9CGAT9YoGJ+7Thm1JKxJpqGt8pv1IYMnOOymJWw4
         DEiJc0bhvAfwN+dln0Qfo1/iVelsTA1WoPkUyXqDs2e5HWz0RAVxcTCTEZLNtns0/dIX
         kQWHlCgBYCww5yhq2Sf3lRNQ17xbZSc6vZHuvIGDIi98miwbqTVoT1c5jZgbsLQ/Ljyi
         K4AZh0tVe29dff7esH2xfBXtEd22V7s2l2Cs0g/U41eYuT6G8/+3QQNfsPdoUddsm68c
         QwMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797666494; x=1798271294;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zc2sMgEGA5jyHd/SyDrJFgvNTEu6Rv2YcwkKPoMdIX8=;
        b=HUCyF/4kpoUx5Y5rq6vYUe7vLDdrkVPvl30d2jd8qiwWyYQO8kyJJILEfOkFOEWro3
         Yf0OLqBmulk7lsk4J59ZvTp2bTO3TzJ8ozldIVsu8s03SctJujavRd0gJs9k2A6dwF5y
         AuRhFl6FvlC0sNDLBjCRmP2oSFV9TGHvAQ8C7/f52CKP7JmwlYVTuIstsLy7ghMA/QSQ
         HkTdNjAW+m04pNh9lJLgf5shZhuCPwEZmEF08GY4g1ixNseCdfbZm4tH/eFYOuQIgnM3
         8olGvLqLCHp0ZXD3pzKgWJIgB9Am5o4Bz+wqwRPd8uknIy+IQ9jDCwyTNDLr+ILUPK94
         ND4Q==
X-Forwarded-Encrypted: i=1; AL+hErECeDyiVb7RIq1A8ePhEdmVdo4a17ZObiE0BEtRnJA1o64Kl1xLwzTuBiumZIvzr9MO760=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdoIeoE6ReBXV1t9EuRN/1dSaIi/2+lqx9cKUyyALwMkhkMmTL
	tUbJRZNAYdC1xG9neRkCBGNb9jAqTs41qYzVvvJ9ekALfuPZPa6RhapB5faJKNAAi5I=
X-Gm-Gg: AZFdTZfQYyTLx7muTJS5sE518lkej6zaaFoMp1RE1zaleIWNsML+VDm7arDs8GE3GOx
	PGezgj62onxsqcgGIVb0bedxSee+3YzDtbF1YNplX6AQAhOWOnaDy5smXlJN+f471Gy8J9nsBw2
	YrrYOxS8wnkRfJXijiV5/5nyhFdwNIG9sYRr81XqfxpOobETAh5zuQr/0KOYIlG3ThcvR5ECVp4
	DiGoYVq2VjkAHKbxEPbS8naWG8ZN+kUn+aW2gjjrpHM0wiXFmg9pzGPJ6nfHnEotGEawGuSPf/k
	jh5/yRY6GnIYrbv0BjGF4gBEOXX+VfSI1y/vK5Df5NrW8KB551hdQZdNNB8WubZXsulZf4oJn8r
	mlpbRptpM0qVRrPPDqU1iFwM7gi3QyjCgrstHf68VfCnPu4vcmmu+ue1GruyEY7wjJvF0k2C+Jf
	EVOLwLpWsn//rR0MLjHO6/kZRv3N8NWTU8npqfqv5EL1n3M2eg9FjN8Q98EdVFrPXhCeuXIsNg0
	f3igVW+sw8ZJ59bXb4TjzRh5MlH4t8PNA9MtiVFTM6eId64/aJyZDG7mczjnE7a8A0W8pGc6Acg
	VqzgNyOTumxlu9fH+BYR8auqgqWNc4vSFPnrj9QQ7jYxmFWD4cyBuLot2mOA4PfWBeV0mYo8W8n
	TISOG
X-Received: by 2002:a5d:5e83:0:b0:4ea:ee80:7fb1 with SMTP id ffacd0b85a97d-4eef64f8ed8mr1226216f8f.44.1797666494007;
        Fri, 18 Dec 2026 23:48:14 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee4ceb9f6sm2131497f8f.59.2026.12.18.23.48.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 23:48:13 -0800 (PST)
Message-ID: <cc251f49-1955-4448-ba5f-a89f4e06e225@blackwall.org>
Date: Sat, 19 Dec 2026 09:48:12 +0200
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Daniel Borkmann <daniel@iogearbox.net>,
 =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
 bpf@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer
 <hawk@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <87h5gb948d.fsf@toke.dk> <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
 <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
 <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 19/12/2026 09:15, Alexei Starovoitov wrote:
> I cannot say that it's black and white,
> but keeping XDP mprog consistent with tcx and netkit
> does make sense.
> 
> It forces each bpf prog to think of multi-prog setup.
> At the same time XDP_PASS being 'pass to whoever is next
> whether it's next prog or net stack, it's fine'.
> Also makes sense.
> 
> I'd like to hear more pros and cons here.

Well, there are a few more, but from my pov most important would be security -
if XDP_PASS can mean either "deliver to the stack" or "run the next program", the program
loses control over what happens to the packets it passes. Today XDP_PASS is final and
guarantees that the packet reaches the stack. If it continued then any program attached
after an ACL or DDoS filter can drop/redirect/modify the same packet. With explicit
next we don't have that ambiguity and the program decides which packets later programs
may act on.

By the way the same ambiguity also breaks position independence - the same program
would mean different things depending on what is attached after it and that changes
every time programs are attached/detached/reordered. With XDP_NEXT, XDP_PASS keeps
its meaning in any position (i.e. every ret code means the same regardless of program's
position in the chain).

Cheers,
  Nik



