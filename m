Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112597;
	b=VrSL+nqZb3CdcX5Ti1YsA9N6+u3cUQC4Urvxjl//OYRS3z5YnJ843lb/tGAU5OyTalpA
	 BC7EAqiZsFClV3pFZjIFCxIROU8lsk8r1UQNHiYRen5ez6GYwDyzB4lEM3g29/GHaq+18
	 s3Q1/y62RaqH5mjgdQKKiIehRbMFt/L+NWCTcFV4aBhp/CW1ntkt/qk4i04t7kqVRgVCw
	 JDoi0yiD2JP5dDirVzX1oPWj0+NNBHRwiA7v/vCneTmEArdVKga3n7I0idZnD2fFgcTRW
	 EwEZRuODGyssk7X4RSDMKHLcp8bIxPnu7/ouszMm+nf/bhBFGzpk61M6c0CI2stWlYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112597;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ikdeaaeQRTeKFqLHFUXgCpT78dT2PeUGjeeJLjsHyRo=;
	b=nBtLvKEo97Vswf5C/KJaw6oDv7hHy7Blu2Ndc0R5U1jrCfU/HlhxKKuWqgkuk3fwIQ5C
	 8BHSLjziBdEZfGB/kyESXKPaJHv94Lzg4zAK9ivBqkVdGKJ+I1PI97fNpyi6f29FhcTq8
	 7VeU7k/PskWUC7XJacz44YVS1wIaULcxngVACupJI081LL44YpU31AuiB6vxWEdfr18Mo
	 Bv/Hf7p+YlyBjl3XEkkw3GCm137epnwLIafUXB98RJE9OoWH4pDDFKpcY4RMbKOGJ6crk
	 UAb14kZThX9rnGjW2SIZFKQPVPpBuv7NPK42PCnEkZ5RBEKBDzw0mQiKRqdmozpGlsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FirSiI7v;
	arc=none smtp.remote-ip=95.215.58.125
Received: from mta1.migadu.com (out-125.mta1.migadu.com [95.215.58.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D335A606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 08:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D335A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FirSiI7v
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ikdeaaeQRTeKFqLHFUXgCpT78dT2PeUGjeeJLjsHyRo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796112594; v=1; x=1796717394;
 b=FirSiI7vK35gS2R4Qmxptr5DPfBVkEPc79LQWQbVB64ddBiLRmxbczLAADABzH7rwAF12974
 KRIeAUGwfY5AmgvSOSbUhbALkE45T2csSdWryeKcYQlNg0v9lo/oCnT6XGk1Q9enrcQ7065HdsZ
 +bCZNURVga4ytAu70UqiVf9Y=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ab3cc96539fa735e;
	Tue, 01 Dec 2026 08:09:54 +0000
X-Mizu-Trace-ID: ab3cc96539fa735e
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: yangtiezhu@loongson.cn
Cc: chenhuacai@kernel.org,
	hengqi.chen@gmail.com,
	loongarch@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/5] LoongArch: BPF: Allow programs 2 KiB of stack
Date: Tue,  1 Dec 2026 00:09:39 -0800
Message-ID: <20261201080939.286311-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a4e07c34-3cb7-caf0-002b-63386b80f726@loongson.cn>
References: <a4e07c34-3cb7-caf0-002b-63386b80f726@loongson.cn>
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

Hi Tiezhu,

On 2026/11/30 19:36, Tiezhu Yang wrote:
> Patch 2 modifies the frame size calculation and this patch
> immediately refactors it into jit_save_area_size(). Please
> order the 2 KiB stack patch before the exceptions patch.
>
> That way, the exception frame changes (s6-s8) only need to
> be added once in jit_save_area_size(), IMO.

Thanks, that makes sense. Will do in v4: "Allow programs 2 KiB of stack"
moves before "Add support for exceptions", so jit_save_area_size() comes
first and the exceptions patch only adds the $s6, $s7 and $s8 slots to
it.

Thanks,
George
