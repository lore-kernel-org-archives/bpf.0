Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798834663;
	b=CKMDZIJOXHCDwI88lhN26JlDNsTJZXnMD8YaM2jqbcZlJ3mCcnmx/c10Mq+skP0afmWK
	 hhfYWw3bqWP0XyrD4jdhI+W/C/J3yh+betgZ1iAW7hZ8H9wGdbwCFF5yiCgIUPut29AUn
	 hofis26ozrPYkUHo3o1n6EHA1UoW5H4jJKT0e/ApYBtvjrQ7HBigRm+sd3rlKzMiC1I7V
	 ctfC2elZmw2CJMqf2Yo714p9zX/XzpQd1lfub7HmF1k+sN5JBv+DSPuh5DRK2/sk561hz
	 06ulECM0gXFSMFtGpKOPOyC1w/blfmxKhHDW3vlPIr+g1zLOHq13t1xak4gD/HcgH+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798834663;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=CeoJlDyMqpWKsyBITbaLr99LLApIon6K0t0XVcceFlA=;
	b=CC0Msy3dlg3pOtRg6hEI811XkfBrW+AuIDguCbZSGdC8eChi4GbWGkXFlT5S6cuq4qvI
	 ojlycjMgLDjsKkfkzx2GrTxPr86RYVkNm50TKz2z3dsS6RZMnZOlKej5uaWu46VUWt1zJ
	 yDYf4KI+M+qi0ZF1llyyRUMc30lA7/z1EyPXjaDaW0xVzcOVwSGgEcp2Xt52mdJJnmbiz
	 cbHjij/dVXzVjdb/mLYvExbmOnBL8bGKFKjWhEQ7cYBlynyNZjQ+QzOxds6zt/Xfi8yht
	 2m3/c6DgtPsdkv2/XFgSUBchqbCKhapqSVoIET6nns50iCv8EGxBHS4kqjicRhNkySA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=cx2TMqKB;
	arc=none smtp.remote-ip=104.207.68.12
Received: from out-93wp-a12.jellyfish.systems (out-93wp-a12.jellyfish.systems [104.207.68.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E58606A684
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 20:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3E58606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=cx2TMqKB
Received: from [10.18.116.108] (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k1FTp4vm7z8sWQ;
	Fri, 01 Jan 2027 20:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1798834645;
	bh=CeoJlDyMqpWKsyBITbaLr99LLApIon6K0t0XVcceFlA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=cx2TMqKBEHLyWkAQ6ybyCfwyfEUFujp6uaqAjE4M9ndViD32y8Mvb72CMVwz6nDmX
	 64G/rD85D7Msb+qY14W1vUzpIMJFNKlQBnv81HfoSmKDUy+IWpeBDRlBFTSiesMJkZ
	 R9el0OBjqHwE+i1ULoxx5wRGW7suFNrJ7ScY8kK6WSZ5WaCHQeJKzAJTnQ4AzBD189
	 iINmUZdYh4E4oM234vfCnSP4DPBhdDL89AMddLn1nUi7x5bKPOF74GRqpWsAANe0q7
	 ztrynNDnVJz1LafBKu4RcOKnwg4KdVz/v6y227NKxOXQd+Lhbv8EjjmfVuDYC1nLsY
	 wXJqMf8JCkSxQ==
From: Tianyi Chen <hi@tychen.cc>
To: Xia Yan <yanxia@cmss.chinamobile.com>
Cc: bpf@vger.kernel.org, Quentin Monnet <qmo@kernel.org>,
    Daniel Borkmann <daniel@iogearbox.net>, netdev@vger.kernel.org,
    linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
    Alexei Starovoitov <ast@kernel.org>,
    Andrii Nakryiko <andrii@kernel.org>,
    Eduard Zingerman <eddyz87@gmail.com>,
    Kumar Kartikeya Dwivedi <memxor@gmail.com>,
    Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
    Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
    Emil Tsalapatis <emil@etsalapatis.com>,
    Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
    "David S. Miller" <davem@davemloft.net>,
    Jakub Kicinski <kuba@kernel.org>,
    Jesper Dangaard Brouer <hawk@kernel.org>,
    John Fastabend <john.fastabend@gmail.com>,
    Stanislav Fomichev <sdf@fomichev.me>,
    "Daniel T. Lee" <danieltimlee@gmail.com>,
    Gyutae Bae <gyutae.bae@navercorp.com>,
    Siwan Kim <siwan.kim@navercorp.com>, Tianyi Chen <hi@tychen.cc>,
    yana06070@163.com
Subject: Re: [PATCH bpf-next v2 0/4] bpftool: Insert TCX programs before or after a given program
In-Reply-To: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
References: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
Date: Sat, 02 Jan 2027 05:17:16 +0900
Message-ID: <179883463688.367637.438753109239881221@tychen.cc>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Envelope-From: hi@tychen.cc

Hi Xia,

>   - Test the empty "dev" case reported by Tianyi Chen.

The new test caught this on v1 and passed on v2. I also checked
that an empty "dev" no longer detaches the XDP program on lo. :)

Tested-by: Tianyi Chen <hi@tychen.cc>

>     With the proposed change to is_prefix(), "prog tracelog ''"
>     in a JSON batch aborted instead of returning a JSON error.

Are you already working on a fix for the JSON batch abort?

Thanks,
Tianyi
