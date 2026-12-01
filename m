Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088593;
	b=jaU4CnAr+L4iyVIqLZLjptrcX4ZP48bkSxhw8zu3A1OG27x1anseF4sJ/1qGdJSRs+CY
	 Uxlrhqoo4pIlMbfeEeTcOxCYeMssUfk0GYr4noXosgNjMwvikEy+6xTSyg6zoe7vUPlI1
	 2st78UttcwZPCgijUV1qe5/naWLvXdn+S7n3hDRlynq53E5DOe3jKreqsDmQnD6QmRMaF
	 0TA5VnGrJHGHN6vZANpNgW+q7Ln4wwOoEM2/fLAVizQ4qV6H260U34/1itUYEdtHoJL1u
	 QHAZrLPghLmFQxVeTK0IqFce+n68ZJXxQjiLMkHWBS+Ghqg3RC2vQK8GMN0/d0PrmCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088593;
	h=DMARC-Filter:Received:Received:Subject:From:To:Cc:References:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=TbJiX8vrOPSu50O6UFI+/suCFy1l5yUlJU2aMApvNMA=;
	b=dBY7sL0rm5he3Xjvtp4TVR6cBQ4L5XXktqAZalYv7E05GZ+Y3mTVRCMv1jA6+ZkaPfYX
	 +Udl9VLnMYQZAEptiTGGaAN9lUc3hzQDuS24f0HBulVwCQuN8c0okTdnhRX93xsLrRJie
	 pU6INvqt74gOR2EUVcTkBrkGLzm9rrbjxzciY81GcIXRS8VSCIB5KT6CS7ty3awtVS6fT
	 0xCxjlRHJUha6dlgcNQi5w0KORQdAEUjGX4lN9pDETVhRz2+j6h5orG/U6mWHg1VtqtgS
	 7UCZZy6DlOTHLzH2dIr/Z2/u/dZH9kvucTGlekgCJOjmvNVvwbLWub6wg59KMMCrPVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94181606A31A;
	Tue,  1 Dec 2026 01:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94181606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8Bx9bQMIw5riIAkAA--.9258S3;
	Tue, 01 Dec 2026 09:29:48 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJCxf88JIw5rS2Q4AA--.47682S2;
	Tue, 01 Dec 2026 09:29:45 +0800 (CST)
Subject: Re: [PATCH bpf-next v3 0/4] selftests/bpf: Handle unexpected failures
 on unsupported hardware
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261116035907.4215-1-yangtiezhu@loongson.cn>
Message-ID: <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn>
Date: Tue, 1 Dec 2026 09:29:45 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261116035907.4215-1-yangtiezhu@loongson.cn>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJCxf88JIw5rS2Q4AA--.47682S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj9xXoWrZF4UWw15Zw17Wry7WFyDArc_yoWDuFXE9w
	48t34kXFWkAFyayF1jg3Z5AFWkCw4rZryUtryDW343Jw15ZF15WF4kAryFva48WrZ3tr9I
	vFs5Aasakr4UWosvyTuYvTs0mTUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
	cSsGvfJTRUUUbxxYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
	vaj40_Wr0E3s1l1IIY67AEw4v_Jrv_JF1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY1x0267AKxVW8
	JVW8Jr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4
	xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE14v2
	6r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCYjI0SjxkI62AI1cAE67
	vIY487MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAF
	wI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc4
	0Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AK
	xVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr
	1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxU7_MaUUUU
	U

On 11/16/26 11:59 AM, Tiezhu Yang wrote:
> v3:
>    - Introduce SKIP_TESTS() as a generic utility to avoid fragile
>      hardcoded string arrays in test runners.
>    - Add missing Fixes tag to the fexit_bpf2bpf alignment fix patch.
>    - Add a new patch (PATCH 4) to handle another unaligned access
>      failure encountered in jit_insns/tail_call.
> 
> Tiezhu Yang (4):
>    selftests/bpf: Add SKIP_TESTS() helper for test_loader
>    selftests/bpf: Skip jit_insns_arena tests if not supported
>    selftests/bpf: Fix unaligned access failure in fexit_bpf2bpf
>    selftests/bpf: Allow unaligned access in jit_insns/tail_call
> 
>   tools/testing/selftests/bpf/prog_tests/jit_insns.c  | 7 ++++++-
>   tools/testing/selftests/bpf/progs/fexit_bpf2bpf.c   | 1 +
>   tools/testing/selftests/bpf/progs/test_pkt_access.c | 1 +
>   tools/testing/selftests/bpf/test_loader.c           | 5 +++++
>   tools/testing/selftests/bpf/test_progs.h            | 8 ++++++++
>   5 files changed, 21 insertions(+), 1 deletion(-)

A gentle ping on this series. Any comments?

Thanks,
Tiezhu

