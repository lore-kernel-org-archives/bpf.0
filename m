Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085820;
	b=DS0TfiEQwh08LD8d88+Yz8weL9ovFQtf5q3i4gJMsdYxOVWUnrl6AKJ6JFBWLHsS0I/T
	 kkJ6zLlmlNMdlkrRkoTFpO0rjIc+AeBoDajU6RnZvRwijskfhRVzTqraqZOMzIPSopTPT
	 nSqr54Rk0FIXxLbgTjJGzqMpiYb6ptP+Yvo0KdK0nuKkyFl9NfuxSoI0399Wb9pEi/7Hg
	 2b/Tir9ecDe/3MFfk6I5lFuQ+Zc0CoGlWPHueSq1Up1sKLXx24qukj5Z7f0heDBB94hdm
	 MK9iRx/M5Gq3RLgJmbpVKBewSANrUlUTx6b/RlNCzBduixcAgGNOow4hqCqapaTgBIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085820;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=xSNa+/B48eTL8f4z/iodrISOAK5pkZsoofICN1AOv1E=;
	b=HTP8k2bYTUag7zkoJvr47k9/cG5wQ6jyEAXLu6qw5otp063XJyLan3/xMc9agAaV24DP
	 Y/928puRUWwd2cr0H9xTlCfhz7zOIJTXJ6Bt0Ul6Dqzgz89nozVLFUJ0E4tjPAiBnZJNm
	 VIlvg+FSWz63HHyUMjrrz8Z9OwVa50Lg5+zZWndrvYQkSlRYmevQ3jvH5U3yYP26wo+s8
	 Ydy0tCMgZkLctOP5t36MfB43CNU8O6U5CcyOXQap0jcQLSbI5r+jzvjnBcUAnUhBIEaHU
	 GsBNss8nhEL49zFNdBkCA3KVTa0WZfF0KwyvvKiQ1afKLISVjI5SSTs5w/lHuwmVYdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40B1E606A31A
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 04:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxLNBBnCxrnL8rAA--.24938S3;
	Thu, 24 Dec 2026 12:14:57 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJCxPs8_nCxrFAZBAA--.62069S2;
	Thu, 24 Dec 2026 12:14:56 +0800 (CST)
Subject: Re: [PATCH v2] LoongArch: BPF: Advertise JIT support for kfunc
 ret_reg_pair
To: Yangyang Lian <lianyangyang@kylinos.cn>, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, martin.lau@linux.dev,
 yonghong.song@linux.dev, eddyz87@gmail.com, memxor@gmail.com,
 hengqi.chen@gmail.com, chenhuacai@kernel.org
Cc: bpf@vger.kernel.org, loongarch@lists.linux.dev
References: <20261221092112.602204-1-lianyangyang@kylinos.cn>
 <c9a0dd08-f0f5-4f51-8e32-19cf00fa8500@kylinos.cn>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <6d0d798c-7dd5-dc51-9e7e-5ced94bca59e@loongson.cn>
Date: Thu, 24 Dec 2026 12:14:55 +0800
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
In-Reply-To: <c9a0dd08-f0f5-4f51-8e32-19cf00fa8500@kylinos.cn>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJCxPs8_nCxrFAZBAA--.62069S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7uw1rtr1ktFy7tw1rGF1fXwc_yoW8CFykpr
	WYkrn0kr4DWryxAFn7Ja17Wry7ZFn5GFWIgF1YyFy5J3Z8X3WxWr1fGwn09FykXw4fK3WF
	v395KFy3Ca1DCacCm3ZEXasCq-sJn29KB7ZKAUJUUUU7529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUP2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1ln4kS14v26r1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r12
	6r1DMcIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr4
	1lc7I2V7IY0VAS07AlzVAYIcxG8wCY1x0262kKe7AKxVWUAVWUtwCF04k20xvY0x0EwIxG
	rwCFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14
	v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkG
	c2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4U
	MIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8HKZJUUUU
	U==

On 12/23/26 6:38 PM, Yangyang Lian wrote:
> Split out the JIT change from the previously posted series, as suggested by
> Tiezhu. The corresponding selftest enablement is sent separately as [PATCH RFC]
> to the loongarch list only.

...

> Changes since v1:
>    - Split the JIT change out of the previously posted combined patch as
>      [PATCH v2], per Tiezhu's suggestion; the corresponding selftest
>      enablement is sent separately as [PATCH RFC] to the loongarch list only.
>    - Switched the Testing command from -n numbering to -t name matching, since
>      the number of enabled selftests grew from one to sixteen. The JIT override
>      itself is unchanged.
> 
> Signed-off-by: Yangyang Lian <lianyangyang@kylinos.cn>
> 
> ---
>   arch/loongarch/net/bpf_jit.c | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
> index 15af1abb5cb6..4779613cc477 100644
> --- a/arch/loongarch/net/bpf_jit.c
> +++ b/arch/loongarch/net/bpf_jit.c
> @@ -265,6 +265,11 @@ bool bpf_jit_supports_kfunc_call(void)
>   	return true;
>   }
>   
> +bool bpf_jit_supports_kfunc_ret_reg_pair(void)
> +{
> +	return true;
> +}
> +
>   bool bpf_jit_supports_far_kfunc_call(void)
>   {
>   	return true;
> 

The code change itself looks good to me.

However, the commit message needs some cleanup
before being merged into the git history (e.g.,
the notes about splitting the series and the
"Changes since v1" changelog should be placed
below the "---" line).

Maybe Huacai can clean up the commit message
when applying, or you may need to send a v3,
that is up to Huacai.

Other than that, I tested this JIT patch on
linux-next-20261221 (with the BPF selftest
conflicts resolved locally), and it works as
expected. Feel free to add:

Acked-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Tested-by: Tiezhu Yang <yangtiezhu@loongson.cn>

Thanks,
Tiezhu

