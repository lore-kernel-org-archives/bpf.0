Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368274;
	b=la0DfbYjU6l1LpkLvOi1DY77Pf/+CK4arF7LuvwWvoGpzFF3Qt5icRqYpYvb8wPMxPp3
	 SCHfKg7HkndS4O4z+MYOXWljHLcPJJCJyL93Peqxlp4xdTI2RnUsQLQUqc+gezJ+7zjYs
	 NmzzEpzkc76aq9EQwm9ya0hqsqd0ymzMZDzBIU3G5XG3866MGFDH/lvnHzgLlmQRBWiSv
	 hdXa4cYRylL+DaVVKRXTA4oFNoDJ4/8u/CpAaQ5dxSkZ9MxZsqnWNShUFIf3FToLRITWK
	 0zkVv9aOL/KjwcMHbm6uq8sPjeAzPWHUFzPxGhJcI9SPp6/7QxkPSv6rQgbtU0zbojg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368274;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zqzhUxRGHuEp03gNwrY1BefCublxOXIEQOgN5tAqs/8=;
	b=o0Shopzh6xbTYU7lkG/23wWzwJDWi7EFbK+u6URnAguEgEuaqXn8vY445Hc0VSorkSjj
	 306ia0r70vsgjFCijz2C1GP4tLEkO0pxmJtNtO5HT5ebczRSEHg6j2m/WYyRCWKRxav6X
	 7hmSsy2OIXtX6G1AH3YpFiiFMsz2fRy1LpcY8H9NPjBpsQ93fB3TFSUTg2/lSiF0s5LSN
	 PxOI0NsX/L1Cs6rmzjrPThB3oCKoJNhDLqBdVsHuqfiJ/kIm5ME/HS6ALv1NmX0roZI/1
	 d4M7kWeu+VjOFPGlAkaFIWhv9NENlx+eAvPobwpBObOycm49h6D7+GD/PW5XipDYTvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vueo5kva;
	arc=none smtp.remote-ip=95.215.58.156
Received: from mta1.migadu.com (out-156.mta1.migadu.com [95.215.58.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00385606A330
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 07:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00385606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vueo5kva
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iatDGvAd8tDYH8TN2FhrbgbSiA86D2svs2PAMBPh1fw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796368270; v=1; x=1796973070;
 b=vueo5kvadK+YTr3YPV4FD4vHe0Tls9YdKf3jBK7YEMzRg2sWDr9otDm4qNzBU736TJwwIW0r
 RVNFzNEi0TYwoNVTd//ltfR4A/HLbkH0+xnHwf5YxsO8gGds7QYTJ7Wzj58xVZcfzH5LLPnbahG
 hUhM0praRcr5Re9Jfnoyxqpk=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dc3c47cebb55e10d;
	Fri, 04 Dec 2026 07:11:10 +0000
X-Mizu-Trace-ID: dc3c47cebb55e10d
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: yangtiezhu@loongson.cn
Cc: chenhuacai@kernel.org,
	hengqi.chen@gmail.com,
	loongarch@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	George Guo <guodongtai@kylinos.cn>
Subject: Re: [PATCH] LoongArch: BPF: Optimize doubleword loads with ld.d and ldptr.d
Date: Thu,  3 Dec 2026 23:11:02 -0800
Message-ID: <20261204071102.14309-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261118081201.10498-1-yangtiezhu@loongson.cn>
References: <20261118081201.10498-1-yangtiezhu@loongson.cn>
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

On 2026/11/18 16:12, Tiezhu Yang wrote:
> Optimize these loads by emitting ld.d for signed 12-bit offsets and
> ldptr.d for 4-byte aligned signed 16-bit offsets, or falling back to
> move_imm() + ldx.d when necessary.

Tested on Loongson-3C6000, together with "LoongArch: BPF: Fix the offset
of stptr.w and stptr.d stores". The jit_insns tests passed, including
the ldst_offsets subtests:

  $ sudo ./test_progs -t jit_insns,jit_insns_blinded
  ...
  #196/26  jit_insns/ldst_offsets:OK
  ...
  #196     jit_insns:OK
  ...
  #197/11  jit_insns_blinded/ldst_offsets:OK
  ...
  #197     jit_insns_blinded:OK
  Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED

Reviewed-by: George Guo <guodongtai@kylinos.cn>
Tested-by: George Guo <guodongtai@kylinos.cn>

Thanks,
George
