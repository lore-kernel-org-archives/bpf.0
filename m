Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368276;
	b=m1bjN29z/31RCKFOnOm3r0S2mY1Q4NTqQXPJZ/hbrDxpHJA6eixGY7qV1Nza6D8W5CIw
	 3mjo8QEgPnh8PTOpGj4gS7LQCytbwJRj84Dx94gYemMjlshhUpLY88I8CC0CzHM7n/hQQ
	 3phV7qwkgDKhgp4sWQpUWJz2Slxtk6k6PEZhj1y8WpiMuL4RM3UO8fjfEpnJfabLY7CKY
	 KG8CPJqBkhLKag6CstrBdQ70n2HsrhH1ADyyuSnrsaWf76toQyZmX94+rblUb6NW4Oth1
	 czeU2BqwpSeCRY2uPyk4IrDpt9ppydqTYiEGBHSc/Cpy2k3dBbkroZHDhxprjHnCQ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368276;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=RRlKUGc1LfOVr6+HlCnuq2nrEEXDATU3x74dCIQd8fY=;
	b=ZEOVEZevvxtXt287JwZiLQ+icl4vxEYosA4UuRxFQ0BmhDBE0Tv19tlWh9E03iPcd6eU
	 ZffVaVhcHEo/sWlNqMGBd9iF1DdyuBCZ4Mz3CDKtxmGs7j9+zozy/3/ocEZD9iC/ESbVr
	 Wu83nYIMDwdehgar2647d28Ly4HzxdG8L9A0MFj8hMmYvjNhixV3ZLYfXXKio/jp6lJ2u
	 fxIutRqWYtewaVLiNBmwmbKL86gV+9AQr5oSEBzpE0Ict4eTyFqi4LAu2ukDir7vXueXn
	 rvzV0NdTPbQM92GRs560LAlijKJLM+jOVWusgbTecKnXatZ1cHGu+G0qbcddoVIHqkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB5E4606A334;
	Fri,  4 Dec 2026 07:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB5E4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8Dxl7WQZxJrYqklAA--.12099S3;
	Fri, 04 Dec 2026 15:11:12 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJCxPs+NZxJreWc5AA--.46370S2;
	Fri, 04 Dec 2026 15:11:10 +0800 (CST)
Subject: Re: [PATCH v1 0/4] LoongArch: BPF: Support instructions array,
 indirect jumps and calls
To: George Guo <dongtai.guo@linux.dev>
Cc: chenhuacai@kernel.org, hengqi.chen@gmail.com, loongarch@lists.linux.dev,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 George Guo <guodongtai@kylinos.cn>
References: <20261123043907.20225-1-yangtiezhu@loongson.cn>
 <20261204065654.13835-1-dongtai.guo@linux.dev>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <676ea3e3-ae42-bcd9-b201-2bb575255e9d@loongson.cn>
Date: Fri, 4 Dec 2026 15:11:09 +0800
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
In-Reply-To: <20261204065654.13835-1-dongtai.guo@linux.dev>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJCxPs+NZxJreWc5AA--.46370S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7CrW7XFyfGF47Gry3tF47GFX_yoW8tF48pa
	93Za9FyrWqk3WfuayDua48Cr1rX3Z5trsrG3WrKry5Jr1DA3W5CryxWw1qgF90gr4DAw1f
	t39aqayjqasxZabCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUB2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07
	AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWU
	XVWUAwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI4
	8JMxk0xIA0c2IEe2xFo4CEbIxvr21l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
	xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0
	cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8V
	AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E
	14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU4s2-UUUUU

On 12/4/26 2:56 PM, George Guo wrote:
> On 2026/11/23 12:39, Tiezhu Yang wrote:
>> Tested with the series of BPF selftests, here are the test results:
>>
>> $ sudo ./test_progs -t bpf_insn_array | tail -1
>> Summary: 1/20 PASSED, 0 SKIPPED, 0/0 FAILED
>>
>> $ sudo ./test_progs-cpuv4 -t gotox | tail -1
>> Summary: 2/14 PASSED, 0 SKIPPED, 0/0 FAILED
>>
>> $ sudo ./test_progs -t callx | tail -1
>> Summary: 6/89 PASSED, 6 SKIPPED, 0/0 FAILED
> 
> Tested the whole series on Loongson-3C6000. These tests are skipped on
> LoongArch upstream, so I added LoongArch to the arch checks in
> bpf_insn_array.c, callx_func_ptr_map.c, callx_rodata_lskel.c,
> verifier_callx.c, verifier_callx_rodata.c and verifier_gotox.c locally:

Thanks for your testing.
Here is the related BPF selftests patch series, which needs to send v2
once jit patches are in bpf-next tree, maybe after the next rc1, but
can be used to test:

[PATCH bpf-next v1 0/3] selftests/bpf: Enable instructions array, 
indirect calls tests for LoongArch
https://lore.kernel.org/loongarch/20261123045008.23691-1-yangtiezhu@loongson.cn/T/#u

>    $ sudo ./test_progs -t bpf_insn_array | tail -1
>    Summary: 1/20 PASSED, 0 SKIPPED, 0/0 FAILED
> 
>    $ sudo ./test_progs-cpuv4 -t gotox | tail -1
>    Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED
> 
>    $ sudo ./test_progs -t jit_insns,jit_insns_blinded | tail -1
>    Summary: 2/47 PASSED, 0 SKIPPED, 0/0 FAILED
> 
> With CONFIG_ARCH_STRICT_ALIGN=n:
> 
>    $ sudo ./test_progs -t callx | tail -1
>    Summary: 4/77 PASSED, 0 SKIPPED, 0/0 FAILED
> 
> With CONFIG_ARCH_STRICT_ALIGN=y:
> 
>    $ sudo ./test_progs -t callx | tail -1
>    Summary: 3/76 PASSED, 0 SKIPPED, 1/1 FAILED
> 
> The only failure with CONFIG_ARCH_STRICT_ALIGN=y is
> verifier_callx_rodata/callx_rodata_misaligned_read, and it is not
> related to this series. HAVE_EFFICIENT_UNALIGNED_ACCESS is not set
> then, so the verifier checks alignment strictly. The program is still
> rejected as expected, but by the alignment check first:

Here is a related fix patch:

selftests/bpf: Allow unaligned access in callx_rodata_misaligned_read
https://lore.kernel.org/loongarch/20261123045008.23691-3-yangtiezhu@loongson.cn/

Thanks,
Tiezhu

