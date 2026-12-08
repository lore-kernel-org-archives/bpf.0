Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705859;
	b=mHj0AF3npI2306ki90iNm9O3eN2viWtXLaOgB5V6bARFJnpjbhRNbC9EI9IpWK3KVERP
	 aPPx4KcPW0bj9TtPcV8iIUOHTAfvsfkqYyhp0VOOB/jX4Vq/rAtgXRuHlaerIkbdanxnQ
	 dBFiKrjBHrRecME98OYKtp/GP4vfuCr/jkOiAAM8eapBfvqLeC09+5WgJ7xr60Zjuu1Ih
	 fe+HnIVLWFMCnAc7u+atd2L2ZW0AxKLWWzlfgcjxGD+Bx6crnHavX9ebuRYzVb+DFW/tI
	 kmBLph3ZNFp+bD+am/ryEeB9rav5ZTDcTGqOJplMIKxlLmZxSxgdwUJgHrVrEeQ1QRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CQxKEEJnmF/9aR0vLUcsKnzIUUrW5Et5Xduz+OJdzrk=;
	b=P2Ns4uJ0jGiMqWBz6NJREyTuNdXQsrx9+6lebCh7nXjnIqEfc8wOKKVns8jeYHWFcrCk
	 u0EucCeLA4wAqTFsiA1NNnlPGQMjMY4CKlIq/k3KOoUR5YLIs2XJfcZs+xbTlZHQdOsU6
	 Q/y7y5SXMAYxzYatepMk5rtgHfcKB5koidFrHbOLFOmjyodo+NOFk+0GHRCXy80As7pbF
	 /I2Z56Vvy7bPIx1VuEYXr9YbVZfQ1xjlxXICsJLswCPMtj+BRQvdzznM6nXiGB+AKXE1b
	 VspnBg76OqP/HEkX5IEpNfjvXSYVY5vu2EldbNBna/mgPmUkHz5DFKj+GaJrzWvwUZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=KXhQi7IX;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A309606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 04:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A309606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=KXhQi7IX
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so4715077a12.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 20:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796705856; x=1797310656; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CQxKEEJnmF/9aR0vLUcsKnzIUUrW5Et5Xduz+OJdzrk=;
        b=KXhQi7IXqJ/vTU95NELXFzrqfLPKn6bV01KuXe4FtS+FUAdILtNBX1difILAdNgZVn
         LmQ+zMrkd2RQFB9bx4i5NT4XgMTlWXqX8B2U2See1VLP4zUHP0vhSsYPkyBiyHGDRlzh
         VRYnZUg5vJWagir+KxED698+w+1VCfWiW7Zuc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705856; x=1797310656;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CQxKEEJnmF/9aR0vLUcsKnzIUUrW5Et5Xduz+OJdzrk=;
        b=VnJc+Q53BenYp5am1/qvod7+/rmQsGJ3mf5LF5M7ATYkto8eJlUMUJss3MBKik4KVJ
         OmKG8oMRGNUs9Ba1SPDQ6SNe+tzm0m6rkvFUqGWijvD6HRNS/bwo+yFz4E+AWLkdPSGO
         0NxuA7naHbZM58jNPTeMLVbNOTn+jZf2jhiTlC/RaXlzT2Fy9IeNL02VQuZEfpxT2voy
         yWXwopidGQMDYav2ZC717kIi1lj7g22UnQ/+DaqAQNvHVEJ1uP3a4/mq8C3zkr8akJJv
         tVKHut/mgA7NAG0JVFQ+i4IM3VT2Lld+SoQlT4OBpQOyyl4KJJMQTCy5Ot0N/4W1uEBq
         zODw==
X-Gm-Message-State: AB4q+uEPx0QJLOzpf8OczX48o/7xrorRikf7RShbzsKVQG9loyJzHpY6
	3Aot8ZkWTH5b15xlsJVdPb/UgjKh77MOFSMl0WxhqHJKDMIsxE4y6PpAlcVh94GFTuheybsynox
	SCf94wAw=
X-Gm-Gg: AZFdTZc00ZZ4M6+Bc8qG0AdTd/qcUmgLPx4Mw6Be6UHGv2WpESw+mbK4nJ9KkUQlHu7
	1fyl3x9hpCnT1FZ8zLG55OzchkHIQwKJiGg14sHqOs7awGroibV2ZGCmpggfJOAPBcdvWOZ7dcg
	DQ/1w25NL8RxVEQEcKTLVWdG2DuOyx3kUP9Rkjw8fKy2M8e1szfheowCF71C8B3umvRqCoBkA1Y
	3XaKXv6foIU7BQOAUD5Vbjd77A+r9e02qJO0+eDX57CfI7rcJ8BsZGHFJZ2JmbtvgXn7ZWCu63X
	iGRvXPVLAGVlxdjjWjcxpqPZaUfH8PbJJJ1PeriN/0ig8/OJZY6h3Tjm66lszIT4gzcVWTlGhNg
	GSHPmZmCQL1FAjWTp8Il3+G/7RMP94rCmpOI6xIqDUWv78mme9MV51KwfcrmqJnJekDaWKfHlKf
	o9h9tRvWioYYBYGhxl/GUjxf0RuZJVlOjjclm5Zb0o/CaNfB+avM4xXDMgfJxE36WKDnWTvu1mn
	QBw3VZpKr+o4myo5fRIfVzjXj+otMx+iTPBNkH3F5H72BQL/QaEJSnwbqCgvJPUkn5t2TVwouSW
	LvDs3a5nPf714vvGIv1gW7w1wGTB3lUlYqEIQugBMQYQ6zb8QTuSDqdOHobjoS8O4/2bBTfZaAT
	xPQ==
X-Received: by 2002:a05:6402:c745:b0:6b5:8719:6d51 with SMTP id 4fb4d7f45d1cf-6bcc1e1df74mr6922779a12.32.1796705856633;
        Mon, 07 Dec 2026 20:57:36 -0800 (PST)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com. [209.85.208.42])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe4570sm3670106a12.20.2026.12.07.20.57.36
        for <bpf@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:57:36 -0800 (PST)
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so4825410a12.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 20:57:36 -0800 (PST)
X-Received: by 2002:a05:6402:1f87:b0:6b1:b97b:745 with SMTP id
 4fb4d7f45d1cf-6bcc1d1ef26mr7027254a12.29.1796705856073; Mon, 07 Dec 2026
 20:57:36 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-8-alexei.starovoitov@gmail.com> <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
 <DNETWU894459.MXG4RIXG1QAN@gmail.com>
In-Reply-To: <DNETWU894459.MXG4RIXG1QAN@gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 7 Dec 2026 20:57:19 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh6e+2wqiuvnQc2zO23dBJk=qkKptvN+nBeQrSYfEOObg@mail.gmail.com>
X-Gm-Features: Aa3M54qHCknD0IAhLKvCsop9ibeLIa5MmHJB_l3C54XIWww7l7-0jYlLyDGNmXc
Message-ID: <CAHk-=wh6e+2wqiuvnQc2zO23dBJk=qkKptvN+nBeQrSYfEOObg@mail.gmail.com>
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org, 
	iommu@lists.linux.dev, gregkh@linuxfoundation.org, kuba@kernel.org, 
	bhelgaas@google.com, robin.murphy@arm.com, saeedm@nvidia.com, 
	leonro@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 13:47, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> As a stopgap we can add a macro like [..]

Ahh, ok, so it's kind of similar to the system call interface issues,
and that macro you (don't really) suggest would be kind of similar to
the (even more disgusting) SYSCALL_xyz wrapper games we play.

But:

> Now BPF has support for 6+ arguments. So both bpf trampoline and
> struct_ops can be redesigned to pass arguments in a natural way.
> Then the prog will be a normal C function without macros and casts:
>
>   SEC("struct_ops")
>   int igb_poll(struct bpf_nic *nic, struct bpf_nic_poll *poll)
>
> This might improve performance too, since copy to stack
> will be gone and the cost of bpf trampoline and calling from
> kernel into bpf via struct-ops will be lower.

Yeah, at least for bpf it sounds like you should be able to walk away
from that horror. That would be nice.

For the system call tables, we kind of can't.

With compat layers and things like various other odd architecture
issues (sign extension rules by ABI not necessarilyl honored by user
space, odd register pairing rules for 64-bit arguments on 32-bit
targets etc etc) the system call side pretty much is what it is.

Thanks for looking into it,

             Linus
