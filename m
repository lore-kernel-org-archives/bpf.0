Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699208;
	b=XU9y90SzyJbLgaHs0qlQggq9dCuDchPaS4QFPbM+k0P/6fjuLJRBuI4u28JXC/2M+x8P
	 /DaXN1rNtWcmrg4hKQ0m2kJamEOZh1b/8YvbP5WYKCw5nOiaxbe/+JamFDrAiYY6uLD7g
	 aXUdFCAgUeFwsm2jjrFY26LDlMd0qiqHlfHieNDq2Z67XT9NNyRd09ajkrXKJ/kbi+dcr
	 jjyeZmXMT8QI/29N+uNfLoUXaQNUR5ux0/wvJw0VykPCpoYra7PwqBU1ZPfFJuOrilD/q
	 LuHUWBqU/zlAZ2bAd2oPeKBR+S3kfTkGMoKCEWSNMLfLKcHxsgeW5SuyFexAwfyCW5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699208;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=7Vj7+Xc6OL5liRu6spvQWEe+Nnvyn5Uy1AyJKh/s3CQ=;
	b=OhXlhFfDbQVyZvuZHEMUgPqgYLQgscgvuSj9nL/bfuSE+p8a5SqCdKzJcpSeSZrYwfO9
	 23SmgZJQ7sFbqeu5S39whE3RtdQV9mW3yNiOdUN97TfK3+XzdckYxYux6Qib7d6/5tRNM
	 NyAWikrk3Vx9TXoNgc3SLp+olr9dMFV1xSBtVKAIVhcQwZABkOYA7VYCu1wUjzHaXE0ys
	 RMI6wikEDGLbPQ5yHZtKzpIS0iSQTM2r+A9AbNEiuqwZ2c6+P822rAOnof9snHVBBWSgs
	 /HNLkxVX1n2sPquolQaY6SQTmHo/qlPWzya01lRbDrJgbXy+ZXyHjU5YFHtGacfFT0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3B23606A31D;
	Tue,  8 Dec 2026 03:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8AxXdA+dBdr058mAA--.14070S3;
	Tue, 08 Dec 2026 11:06:38 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAx1cw3dBdrA2o6AA--.20769S2;
	Tue, 08 Dec 2026 11:06:32 +0800 (CST)
Subject: Re: [PATCH v4 0/6] LoongArch: BPF: Add private stack, exceptions,
 large stack and arena support
To: George Guo <dongtai.guo@linux.dev>, chenhuacai@kernel.org
Cc: hengqi.chen@gmail.com, guodongtai@kylinos.cn, bpf@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261201095106.468000-1-dongtai.guo@linux.dev>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <13fabaf7-4c4e-6209-e78d-6486c465e889@loongson.cn>
Date: Tue, 8 Dec 2026 11:06:31 +0800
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
In-Reply-To: <20261201095106.468000-1-dongtai.guo@linux.dev>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJAx1cw3dBdrA2o6AA--.20769S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7tF4rCFWkJrW8Zr17Xr1kZwc_yoW8uF4Upa
	nrZ39Fkr4UGw1xuayUAa1Igr1SyF95JFWxGa1rtry5tr1DZ3WjkFyxWF4q9F90k34Ykw1F
	v34xCFWjqasxGagCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUBjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYI
	kI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMx
	k0xIA0c2IEe2xFo4CEbIxvr21l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67
	AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8I
	cVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI
	8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v2
	6r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jepB-UUUUU=

On 12/1/26 5:51 PM, George Guo wrote:
> From: George Guo <guodongtai@kylinos.cn>
> 
> This series adds the following features to the LoongArch BPF JIT:
> 
>    - private stack
>    - 2 KiB of stack for programs, the same as on x86-64 and arm64
>    - exceptions (bpf_throw)
>    - sign-extending loads from arena (BPF_PROBE_MEM32SX)
>    - atomics on arena pointers (BPF_PROBE_ATOMIC)
> 
> The series is based on 7.4-rc5 with the following patches applied:
> 
>    1. My 1 fix patch:
>       LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores
>       https://lore.kernel.org/loongarch/20261118071444.10258-1-dongtai.guo@linux.dev/
> 
>    2. Tiezhu's 1 optimization patch:
>       LoongArch: BPF: Optimize doubleword loads with ld.d and ldptr.d
>       https://lore.kernel.org/loongarch/20261118081201.10498-1-yangtiezhu@loongson.cn/
> 
>    3. Tiezhu's 4 feature patches:
>       LoongArch: BPF: Support instructions array, indirect jumps and calls
>       https://lore.kernel.org/loongarch/20261123043907.20225-1-yangtiezhu@loongson.cn/
> 
> "LoongArch: BPF: Allow programs 2 KiB of stack" needs the stptr fix:
> stack stores beyond the signed 12-bit offset range use stptr.{w/d}.

I tested this series on Loongson-3A6000, all related
BPF selftests passed:

$ sudo ./test_progs -t struct_ops_private_stack | tail -1
Summary: 1/4 PASSED, 0 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t verifier_large_stack | tail -1
Summary: 1/18 PASSED, 1 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t tailcalls | tail -1
Summary: 1/43 PASSED, 0 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t exceptions | tail -1
Summary: 1/119 PASSED, 0 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t verifier_ldsx | tail -1
Summary: 1/24 PASSED, 0 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t arena_atomics | tail -1
Summary: 1/11 PASSED, 0 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t libarena | tail -1
Summary: 2/45 PASSED, 0 SKIPPED, 0/0 FAILED

$ sudo ./test_progs -t jit_insns | tail -1
Summary: 2/52 PASSED, 0 SKIPPED, 0/0 FAILED

Tested-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Acked-by: Tiezhu Yang <yangtiezhu@loongson.cn>

Thanks,
Tiezhu

