Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038084;
	b=r3SHvgOQ+Ld4C3GHB9QOso/Kxjdi/SyV6nZQMIcrqsK3RGEjOAUWssu76WZbIZtFHZLT
	 zI+ofVhElnu5hqq0Gazrk/xL9c3QNbYmbgI8KCiRfpX6UGS2Wj/lGJCynTbbQ+8ZK90PE
	 bSg5TVBzy04mSfZ9oQU6UJhCwH0tfjaL2szA+XDeHvYHIPTJt3IWyvxiNLtOM7+FiZOe0
	 XrQDuEYMadNzpnGQA7EEisQLqPTP2xa0m9XIBZmpYU2HNiiYXwgZcKHwXgXvABlsjRnY0
	 Q6vgZXZNZU/E7osnOXhPIyt+rlMildxU+kUyjbtyUSjLLpeZ3tDHNpebVUs2BVYtHwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038084;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=LQQiapfj1xRCZTZPGltGUJanOrK6qiABJ2Dp7EHBfPg=;
	b=Hf7dXI+QZsXs2E1IUFjHruSZtoMwMHugEfH+OwSmATptZCJKOtIOCu/HhOGfhRlpHGX7
	 OaOkoMRxgd35Dt9r393/SX2KHo5xvUogZmiIEKrsvzZg6HuI4IR+bRgaUyWePtDI060n/
	 texLlrOTqWn1+PEOtwQfxS7bliVGI7RckmQ8haemw8p9qT+iynyQ5jB9wXlC2bjnBcgei
	 V6ShKYwLDrHAHDpc+TxVtyccz/zoEVtzexPbnXh3jepIRwf0Eq0UYVxflw3T9cN1zyVua
	 gqwlgJ6GIB9wuJKt18mPUcIem2+Vi5iEPDSPHEETK978XcoCihrAOffHGiVSds65vvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C924606A320;
	Mon, 30 Nov 2026 11:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C924606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8CxPNC_XQ1r90QkAA--.8758S3;
	Mon, 30 Nov 2026 19:27:59 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJCx9cy5XQ1rWkM4AA--.18133S2;
	Mon, 30 Nov 2026 19:27:55 +0800 (CST)
Subject: Re: [PATCH v3 2/5] LoongArch: BPF: Add support for exceptions
To: George Guo <dongtai.guo@linux.dev>, chenhuacai@kernel.org
Cc: hengqi.chen@gmail.com, guodongtai@kylinos.cn, bpf@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261126034048.7370-1-dongtai.guo@linux.dev>
 <20261126034048.7370-3-dongtai.guo@linux.dev>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <b4b1b7d5-4c9b-3772-b616-110f74d1f303@loongson.cn>
Date: Mon, 30 Nov 2026 19:27:53 +0800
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
In-Reply-To: <20261126034048.7370-3-dongtai.guo@linux.dev>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJCx9cy5XQ1rWkM4AA--.18133S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29K
	BjDU0xBIdaVrnRJUUUBmb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26c
	xKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vE
	j48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxV
	AFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x02
	67AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6x
	ACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E
	87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0V
	AS07AlzVAYIcxG8wCF04k20xvY0x0EwIxGrwCF54CYxVAaw2AFwI0_Jrv_JF1l4I8I3I0E
	4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGw
	C20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48J
	MIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMI
	IF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E
	87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUcDDGUUUUU

On 11/26/26 11:40 AM, George Guo wrote:
> From: George Guo <guodongtai@kylinos.cn>
> 
> In order to implement JIT support for BPF exceptions, bpf_throw() needs
> to find the frame of the exception boundary program by walking the
> stack, and then call the exception callback with the stack pointer and
> frame pointer of that frame.

Please reply to the Sashiko AI review comments:
https://lore.kernel.org/bpf/sashiko-outbox-234712@kernel.org/

Thanks,
Tiezhu

