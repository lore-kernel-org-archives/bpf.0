Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367427;
	b=HOer7IO6DDILRfxvk3n/yp4hF4kxwx8LiUp6xhOTbv/FKb6jB7TS7cV3GW1/YAkMxeNj
	 Yadql6NvaWiFYFXhz9pqOP/l6LlRRTqI1Nyq988GV2qPXT3ZWGV5tyGatcJyGFzxJ9c5q
	 PJ4t1/j6E9LWmzEdaLYbqvYk/cMgpNNYW5AIRGg8rvbKCbnFPnhZz9ZJRX7U7ZWyVxRux
	 V5Uv2Su/O5DjWAdd6CQQwkbN8EfyyPjwtabM41+BLOAUeYYziDyNtY/KzF+A75KxC2T79
	 zI5V1PBV2mecG5F84Z6UAvme8zcaDA1/YGJqvkNVzBzs17+OD1aBOtNqwggVxEazB0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367427;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YCw2zcrSdpkQFQUEYPPilJy14G6RYDQLIadoRaEZUe4=;
	b=NJxygwJ5aWCDQ14eUtO9vAKOPDvB/qoM1LOcJBt6UbLF4XPNwfX1z9WtXjTmnEV68Y0g
	 R7YvTp4SyOcRDCtcsokoDusXj3XtbXqibVT0qTmvtg99j93P9Pp/cA5hoo3VlTd/FRHhF
	 O5XJotQTT1ID6jdr0XIxUPz2cP/HbbCzrfkLR6i3WeCW7ruCgEQc6g3inD3TdkkMM4les
	 bXaitMgF4zp/VUZOHoXMy/Tf6LYXNyc5HI6TgJAKcO/55fbTf1e817mEFor8tQCCDggOl
	 eQn6m9a6LhioxQcm/jF2X4DHX4e0jqcIQcvX4lfTwvK0ttjkdlPm41CXC5lg0jzwiKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rmJ0iBy3;
	arc=none smtp.remote-ip=95.215.58.193
Received: from mta1.migadu.com (out-193.mta1.migadu.com [95.215.58.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309CA606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 06:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309CA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rmJ0iBy3
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=H4g61ryDlFM2nx3QEmxhZwa5lyGH9U1RJUJ/svrwgEs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796367424; v=1; x=1796972224;
 b=rmJ0iBy3WMzkTAaNtU06+NHzYiDPCf1e4NBOYMbOIhdH9SAqIs2CDM0xBZIvDY4ek9RIaa/p
 dZpELHdUdlU+HZfddSUDSH/kBYUeAAhRa/uXO0jNvLFndUOCuSB6j6+XFzN5ObXP2PgGooZTuUb
 69abGphlDgtfWbvV5iYlWqRQ=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dafa76d8770a6c11;
	Fri, 04 Dec 2026 06:57:04 +0000
X-Mizu-Trace-ID: dafa76d8770a6c11
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: yangtiezhu@loongson.cn
Cc: chenhuacai@kernel.org,
	hengqi.chen@gmail.com,
	loongarch@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	George Guo <guodongtai@kylinos.cn>
Subject: Re: [PATCH v1 0/4] LoongArch: BPF: Support instructions array, indirect jumps and calls
Date: Thu,  3 Dec 2026 22:56:54 -0800
Message-ID: <20261204065654.13835-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261123043907.20225-1-yangtiezhu@loongson.cn>
References: <20261123043907.20225-1-yangtiezhu@loongson.cn>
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

On 2026/11/23 12:39, Tiezhu Yang wrote:
> Tested with the series of BPF selftests, here are the test results:
>
> $ sudo ./test_progs -t bpf_insn_array | tail -1
> Summary: 1/20 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs-cpuv4 -t gotox | tail -1
> Summary: 2/14 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t callx | tail -1
> Summary: 6/89 PASSED, 6 SKIPPED, 0/0 FAILED

Tested the whole series on Loongson-3C6000. These tests are skipped on
LoongArch upstream, so I added LoongArch to the arch checks in
bpf_insn_array.c, callx_func_ptr_map.c, callx_rodata_lskel.c,
verifier_callx.c, verifier_callx_rodata.c and verifier_gotox.c locally:

  $ sudo ./test_progs -t bpf_insn_array | tail -1
  Summary: 1/20 PASSED, 0 SKIPPED, 0/0 FAILED

  $ sudo ./test_progs-cpuv4 -t gotox | tail -1
  Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED

  $ sudo ./test_progs -t jit_insns,jit_insns_blinded | tail -1
  Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED

With CONFIG_ARCH_STRICT_ALIGN=n:

  $ sudo ./test_progs -t callx | tail -1
  Summary: 4/77 PASSED, 0 SKIPPED, 0/0 FAILED

With CONFIG_ARCH_STRICT_ALIGN=y:

  $ sudo ./test_progs -t callx | tail -1
  Summary: 3/76 PASSED, 0 SKIPPED, 1/1 FAILED

The only failure with CONFIG_ARCH_STRICT_ALIGN=y is
verifier_callx_rodata/callx_rodata_misaligned_read, and it is not
related to this series. HAVE_EFFICIENT_UNALIGNED_ACCESS is not set
then, so the verifier checks alignment strictly. The program is still
rejected as expected, but by the alignment check first:

  misaligned value access off 352+4 size 8

instead of the message the test looks for:

  read of 8 bytes at offset

Reviewed-by: George Guo <guodongtai@kylinos.cn>
Tested-by: George Guo <guodongtai@kylinos.cn>

Thanks,
George
