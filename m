Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274545;
	b=EkbrBtCR4IJsjBHg9SEHi7/ZDCAEDG70UeiVUM2NAssEOU4tm9NCWdp/nB+PK0GpKy3A
	 BTFyQwZLU+R1UZvL2huTUd7rLSIeyJWnfPMFoO/9sW4icajk8d2mqDXWS+SEU+QkWSMvM
	 mVsuLpi5Ud0OlOrreJsDpeBH6BGk07gJbNoh6sOK35c317WrKbvBRHkTmKNu+aTqzJpoj
	 RLaPdy1+r90kRybnrMcyJrNXhlYDHyX1v49RnOIQimVYyMd2m+dkIaHGwBPSDFtGP3Lfu
	 U/IZ+6IXvJYTJbSggImB5VDCeTwpk28x7uWEXejVkmY9V/Bu8Mu4q5Guud8aqdMmXhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274545;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=3IgyC3cRWqHoVSzQf7KkyqnQNPTBy4aioQKudvMHvE4=;
	b=A+10vKCpUQyWGCsHP7UQgRIO5OBFHuZLAgAdo9W/0tLhi5gwoIoaADugLaFiLFijKZbS
	 O/IfCfPj9dZUm6aGHyGMLCNnAPIAXUSiuU+ysJ1/PdVc7s8T1OWwnCdq4YtmoY/NDns4R
	 owBx0qdHAl6f84WGl8w4WpBxpmZ9NB2BrUupz2DIu6EyrE8mhJPyBe1UdRCdFG3ZKnjY1
	 SPmAG3GLPQcF8VgqD3LCjFeHblM1YlAqh3KDqyhjJ9t8aRN/fH+wrjhfdyguaHwzleIeQ
	 eAKvmnQbtx6AyDXktP2ldBGiaBZurIRcBTVZN9lFQG10Wg3YSW5g8/HmMmS+vDkPDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63613606A32C;
	Thu,  3 Dec 2026 05:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63613606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxLNJo+RBrS0olAA--.38922S3;
	Thu, 03 Dec 2026 13:08:56 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAx3c5k+RBrKvc4AA--.46405S2;
	Thu, 03 Dec 2026 13:08:53 +0800 (CST)
Subject: Re: [PATCH bpf-next v3 0/4] selftests/bpf: Handle unexpected failures
 on unsupported hardware
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261116035907.4215-1-yangtiezhu@loongson.cn>
 <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn>
 <DNASQAL4SCCB.2FSZNY7167QWD@gmail.com>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <143195c4-835b-3237-332a-21b0c1fb077f@loongson.cn>
Date: Thu, 3 Dec 2026 13:08:52 +0800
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
In-Reply-To: <DNASQAL4SCCB.2FSZNY7167QWD@gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJAx3c5k+RBrKvc4AA--.46405S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxZrWDZw45WF4rWrWxtFyfKrX_yoW5WFy8pw
	4Fka9rCr47tr1rArZrJw18WFW0q39YgrWfZa18Kay5CFy5Z34UCr1jgF17Ja4DKrs7Z3yI
	gryfKanF93W3XwcCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUvFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCYjI0SjxkI62AI1c
	AE67vIY487MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8Zw
	CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x02
	67AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr
	0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxU7_Ma
	UUUUU

On 12/3/26 12:00 PM, Alexei Starovoitov wrote:
> On Mon, Nov 30, 2026 at 05:29 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
>> On 11/16/26 11:59 AM, Tiezhu Yang wrote:
>>> v3:
>>>     - Introduce SKIP_TESTS() as a generic utility to avoid fragile
>>>       hardcoded string arrays in test runners.
> 
> Every runner still has to call it. The series changes one runner.
> More than 20 objects with an arena map go through test_loader.
> verifier_arena, verifier_ldsx, verifier_zext, compute_live_registers
> and stream fail the same way on 3A5000:
> 
>    run_subtest()
>      bpf_object__load()              creates all maps of the object
>        arena_map_alloc()
>          bpf_jit_supports_arena()    false without SCQ, -EOPNOTSUPP
> 
> I'm not going to accept any selftest tweaks because loongarch
> doesn't support some feature.

Understood, thanks for the clear explanation. I will drop the
SKIP_TESTS() and arena skipping patches (patches 1 and 2).

CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS is not always set on arm,
loongarch, m68k and riscv:

$ grep "select HAVE_EFFICIENT_UNALIGNED_ACCESS" arch/*/Kconfig
arch/arc/Kconfig:	select HAVE_EFFICIENT_UNALIGNED_ACCESS
arch/arm64/Kconfig:	select HAVE_EFFICIENT_UNALIGNED_ACCESS
arch/arm/Kconfig:	select HAVE_EFFICIENT_UNALIGNED_ACCESS if (CPU_V6 || 
CPU_V6K || CPU_V7) && MMU
arch/loongarch/Kconfig:	select HAVE_EFFICIENT_UNALIGNED_ACCESS if 
!ARCH_STRICT_ALIGN
arch/m68k/Kconfig:	select HAVE_EFFICIENT_UNALIGNED_ACCESS if 
!CPU_HAS_NO_UNALIGNED
arch/powerpc/Kconfig:	select HAVE_EFFICIENT_UNALIGNED_ACCESS
arch/riscv/Kconfig:	select HAVE_EFFICIENT_UNALIGNED_ACCESS
arch/s390/Kconfig:	select HAVE_EFFICIENT_UNALIGNED_ACCESS
arch/x86/Kconfig:	select HAVE_EFFICIENT_UNALIGNED_ACCESS

$ grep -B 4 "select HAVE_EFFICIENT_UNALIGNED_ACCESS" arch/riscv/Kconfig
config RISCV_EFFICIENT_UNALIGNED_ACCESS
	bool "Assume the system supports fast unaligned memory accesses"
	depends on NONPORTABLE
	select DCACHE_WORD_ACCESS if MMU
	select HAVE_EFFICIENT_UNALIGNED_ACCESS

What about the following three patches that fix verifier alignment
rejections when CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS is not set:

selftests/bpf: Fix unaligned access failure in fexit_bpf2bpf
https://lore.kernel.org/bpf/20261116035907.4215-4-yangtiezhu@loongson.cn/

selftests/bpf: Allow unaligned access in jit_insns/tail_call
https://lore.kernel.org/bpf/20261116035907.4215-5-yangtiezhu@loongson.cn/

selftests/bpf: Allow unaligned access in callx_rodata_misaligned_read
https://lore.kernel.org/bpf/20261123045008.23691-3-yangtiezhu@loongson.cn/

Would you be open to taking these three patches as a separate series?
If yes, I will send v4 for them; if not, I will drop them too.

Thanks,
Tiezhu

