Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282177;
	b=WBIG6S30qQiLFTw//gr/beo+Nj52dyHCMds0ocpxTHKpIJaMhPnQv/3bhPvFpg/4UmUc
	 PD8ExL6yvKPaMhbiChkNfhiCz96t7pL6cJ2vWN6xIfxkl63BgNusMy5K/C+g8P73A0KmX
	 KXuSDDUAdv6fsStN6m+Y0id4hASninha+pmi9CgclpUib2+cgGgAf7n7MhLyceTWa8ZQB
	 0Gv/1lz3x81eSON1B98HKMhn5aZWffSXjXJzRaSL1dcWeSvR6RNhXTK9ZmtAF2E2MaY2C
	 LQvPkg1Qx+x4NXz6DRjpbnswowK+cKm3jQtRkY0DMJKig7CdiBMfpU5feLkcNy5ae0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282177;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=FU3ZyNaa/gYblHKHpB887r581w1jVK3BaVGrYxypGSc=;
	b=jk+j+hMNsESUvwOv2RScQc1uw3+Hkms9IPfpFjkAfkIU/h92hzpXX61504yby5J83vI9
	 dWpBnphrq7+gmZV2sgPk9mm0vbX6VuS1n0+/ZXUx9vgzBxNeRLnevqh2BJS/Xeo2BM/rm
	 FuPIaxvf4kEpv1GVRYoZivxOdDko++3DSNNcGsmBa66dFxU/Yjt5xDcStyNw0fpkg7D5I
	 mVLOVU05+WAhJUHEOA40Tri81/n4jWK9kA8XCHKqAcz/udfGG1M/8FNEmOE9pSQcnzzJM
	 eiq4K74tSK/XILFU0pM50ojTjVeqKQJEid+leesCp5r0inXuTxLamxgPLWi66XMU14g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE3C606A322;
	Thu,  3 Dec 2026 07:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE3C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jg5WW3z5gz1c0jH;
	Thu,  3 Dec 2026 15:15:51 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.252])
	by mail.maildlp.com (Postfix) with ESMTP id 9E1C04057A;
	Thu,  3 Dec 2026 15:16:10 +0800 (CST)
Received: from [10.67.111.192] (unknown [10.67.111.192])
	by APP3 (Coremail) with UTF8SMTPA id _Ch0CgAXGfw5FxFrCUGtGg--.38285S2;
	Thu, 03 Dec 2026 15:16:10 +0800 (CST)
Message-ID: <fb6bb430-d180-483e-903f-c17b6c943f4c@huaweicloud.com>
Date: Thu, 3 Dec 2026 15:16:09 +0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next 1/3] bpf: Move bpf_arch_text_invalidate() out of
 pack_mutex
Content-Language: en-US
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>
References: <cover.1796223449.git.xukuohai@huawei.com>
 <8eca5da12269d64986653a069f02f07fc15720eb.1796223449.git.xukuohai@huawei.com>
 <DNAS9J70GX93.1CVY6I5L2V9I2@gmail.com>
From: Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <DNAS9J70GX93.1CVY6I5L2V9I2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_Ch0CgAXGfw5FxFrCUGtGg--.38285S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYs7kC6x804xWl14x267AKxVW8JVW5JwAF
	c2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII
	0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xv
	wVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7
	xvwVC2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY
	04v7MxAIw28IcxkI7VAKI48JMxAqzxv26xkF7I0En4kS14v26r1q6r43MxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
	1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcS
	sGvfC2KfnxnUUI43ZEXa7IU1zuWJUUUUU==
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

On 12/3/2026 11:38 AM, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 07:13 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
>>   	if (WARN_ONCE(!pack, "bpf_prog_pack bug\n"))
>>   		goto out;
>> +	mutex_unlock(&pack_mutex);
> 
>> +	mutex_lock(&pack_mutex);
> 
> can we invalidate before the first mutex_lock() ?
> Then a free takes pack_mutex once.
> Puranjay posted the same fix in that form, but it slipped through the cracks :(
> https://lore.kernel.org/bpf/20261103142856.463063-3-puranjay@kernel.org/

Yes, that's much cleaner. I will pick up Puranjay's patch in v2.

