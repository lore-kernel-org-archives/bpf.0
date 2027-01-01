Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815292;
	b=lkdKRH/Enrp8FeSfAWSTTgxH67qyASjqa7MBJWJGwm/jktrCud99USzUeLTLtXZO7EvA
	 0bqDstRIp4IXGx8JgLbjew/8ksgyp5F3dhFxNgeivqYEQoRMF1VGPsX5zGsLcJMBKwaUK
	 OHT0BLz/eyu7EP9uuj82itOYuvy4tXrP5kwADzWlgb90JcJ1hSSpCUp8Fdq/qAYETm/PF
	 3AkmuseKlYQD9HYpTm5T7bhkAZ1WOjn1dQ5gqfDau+1gaSYzP9Cblt0dhfe0ls3v7Eop7
	 TRu+mt4KxK0r1GbmYPs61v3E+GTWAQ9LRxFBcNiF5BwrrC+iDz3fTD7/ma1dcAPy8Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815292;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LPy9s9m5IhJKhSqySF/UFDPlOZmQuxu4J7Zvfue6JY8=;
	b=BW+4+cjrbCwv6MWWBgLj0dw4MBo0/USSsb03fD5J5ULX6GjxO9GyF2YHjix7OILOl3ml
	 HLrQjo2AS6u+c/7yEz6hMXGUTITE1mRMFpEKX/yL45nSdTi1W8C0kZW7cDoqkQ1Uneshf
	 0QcddEbtCxFAVPO5sL0Mjej5nLsIv5MadmyKJU0NuYE/9RYF53LdJSztFD1GruSvxyP3/
	 C1wrZvawpNuAuIf5y9VYfCaFkzg/4bKCyqcQvFxHXpqbwCBFVpqGr1mb3ClWEXpdzwusO
	 MnsRx3zfr3mFzhuyAujtjdCDKPdC755aXixDddmR62Cqr9IIrppWp2HKPgP47dK7TnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=XPEE9sk6;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFB43606A31F;
	Fri,  1 Jan 2027 14:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=XPEE9sk6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=XPEE9sk6+zSkWTKh/cD5NV07eRI1Nno8Achiwx1dZAzbuTLhSdMiqkVx2In66ojNBAn0Zo2Bor7i2
	 vrHXGKxAFb2LdTixjg9Zs5KPcEfRVTbr+eSxCytSorANvyXnWCv1L1kQqKP5g5RE2CDYmBZgB0Nzb8
	 TzwsaQAYWelj4KCM=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b37be36811-3c696;
	Fri, 01 Jan 2027 22:54:46 +0800 (CST)
X-RM-TRANSID:2ee46b37be36811-3c696
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.60] (unknown[112.23.106.205])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b37be34548-108e6;
	Fri, 01 Jan 2027 22:54:46 +0800 (CST)
X-RM-TRANSID:2ee96b37be34548-108e6
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: Tianyi Chen <hi@tychen.cc>
Cc: bpf@vger.kernel.org, Quentin Monnet <qmo@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, "Daniel T. Lee" <danieltimlee@gmail.com>, Gyutae Bae <gyutae.bae@navercorp.com>, Siwan Kim <siwan.kim@navercorp.com>, yana06070@163.com
Subject: Re: [PATCH bpf-next 0/3] bpftool: Insert TCX programs before or after a given program
In-Reply-To: <179865921387.221884.17026784073691919368@tychen.cc>
References: <20261230075055.e221eceb261d1f51.cover@cmss.chinamobile.com> <179865921387.221884.17026784073691919368@tychen.cc>
Date: Fri, 01 Jan 2027 22:54:45 +0800
Message-ID: <20270101145445.03a4e2dd84e22c77.tianyi@cmss.chinamobile.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Tianyi,

Thanks for the Tested-by and for checking the link case.

> Both fixed here. Turns out "" also works as "dev" though:
>
>   bpftool net attach tcx_ingress id "$p" "" lo prepend

I missed that one. In v2 [1], net_parse_dev() rejects the empty string.
I reran your command and checked that the program order and chain
revision stayed the same. I added the case to the TCX selftest.

> I tried Sashiko's suggestion to handle this in is_prefix().
> That caught this one too, without breaking "pre" or "over".

I tried that too, but it made "prog tracelog ''" abort in a JSON
batch. I kept the checks in net.c. "pre" and "over" still work.

[1] https://patchwork.kernel.org/project/netdevbpf/cover/20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com/

Thanks,
Xia


