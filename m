Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591201;
	b=J+JTP5lcbpuxxM/Uel+Al+x76x6venDiHGDOqsLMgljrtTNZ5fZPXdsgLMLqKK6XF2QQ
	 m0qxVu6EXtrTZGpRhqxSwbNFu2k5VGa0l4EhHDv3nLBNy87R4oy4L36s/brngOGxMqz3L
	 2Ly+MxpxxM+B1dlwQNGT2oANcBf1OyBNfmAmq53EW3dujtyTJQD7w9ji6+mFuGsdt4LsD
	 r1lKIehxUpak5QSSpwjNF6YQNLBeKgfIzxGaiR8p1M4L8aHgk8RhcSbqRtDp9BaY+3bsp
	 s/iS/XX6cXyXVqY0SrP366FiWWOaZmL1/RNfuzX4thKx3RQdlEiuQQEHCd1MpETJKzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=akI7GISqlSy/1vQONFGPpnErYP8LAyB/nJYyQ+jKfNo=;
	b=5FYY6MOMndvXAIB/qdx24WEqAWbv+WuDaLFHkyEM4ewDMGoj6BOrhQ5aUAQiaQu1Fdz2
	 syy32OJm97UwXvjQ/yskrzEY41t/IK1oWpx3bzjuC8pNrL7BcA6XEK6+m/lY2uBSBJ/sh
	 MH+wv+Lb6D6FdmM7u+VVXdRn/Y5dRCHb8x3eW/ACxoJck7kkvoo6FVNtY5eiQp5043zTS
	 gm4E87UrF88FocusGjnuTVPG6hkiGJ1rcj3EbBz8olHXfVXK9qdwQm+OzFYtwOSUjQM9S
	 7DjhjRJeRAyfxVonFY6R6yetDlC+mBxwwt2Ntw5i10041NU5sNx79CvT+HQxllhRGDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ox2YA/Ea";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFFE606A338
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BFFE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ox2YA/Ea
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c566eb60272so310962766b.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591199; x=1798195999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=akI7GISqlSy/1vQONFGPpnErYP8LAyB/nJYyQ+jKfNo=;
        b=ox2YA/Each0iBcqImeLgISJFpWkEdktKoPOaH+gUBpHHF/hLmqNUU3mgDXA+fIbQjg
         KP0v+CkEE9JA0mIxPlxxiOrAOLdYAkOuwQNvGZ0zedD2pn/lGEv/7vDxnNhQDE2LWUcs
         CVzL2ARzK633MqRVjlzPN8C5qESFdpyPk+sNMyEBon5DS29QDe1+l38E84+YSyU7oyxw
         2pE19VxXV7FmAY5ljb0Qx08flkT+tiuoAk1dp3qeXRfyVBp4Smehqxi8EM/CrrSupvKN
         BbPb/J7oPFxRQWfBgIOiMeVG4kEIWkY+CoCfbscF2SjJG2FEQq5PQA/Ki2BCGoViyqVq
         WAuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591199; x=1798195999;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akI7GISqlSy/1vQONFGPpnErYP8LAyB/nJYyQ+jKfNo=;
        b=tGT7urd7ZqnSC0UwDrEMQYo95FXtx3xbS27ADN8t2XqMw+ZH8eWJTwWAa164tkc06n
         zFakixkwt+ANOKdOwOUqEWTLwUY4MBZpIwbnO/oLRpV92XG2fmNbd9En5zlyA+delqcf
         wfmbVuSL6qsWxvdBJK141kCTTPvnc6zg8eCsPOeHmBiiR4G8tdDiIj4QY9i3yugGgANn
         tL39v91y/XMzGwgDg3NMwv6qSLSMQ2is/5D7atZx7xrjNRskI/MDcVd2bRCCb4sGDxlc
         rtdcJnr8d6NTWa30Zk6nvbbC+3VmYkYqlwG+lJXjqtfSlMXuKTJfVGf4i+kbqZpbxOdJ
         MV2A==
X-Forwarded-Encrypted: i=1; AL+hErFiO5/jY75JY9W35npodyAx5DXRDT3bezRMvlvnW+y0qwTRSuNUkjzjqI+fBsB0UdWZQR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqJd+6sV07XQ/Gps1B5Nq53s0Jxe/ULReCYL+VsxVczGMME/F6
	FL5e8KYAijfU3TFOqDa2A/v+YzeokkMkOsnLZwJLVM81ys/ISoNoIAr2ypjR9/C1/bE=
X-Gm-Gg: AZFdTZfJCvNYpsmLxYYieaO0c6Y9OvGWEQU1AspSDWfq0N1L3AYmSMjlOkL41Pp6pxJ
	NpD9sfG+6dAhohqHqwzN6upzhw7R0BoRk1qNicPwPrhUC6RPFjJ0wsa/ez0HedJaUyh4TK1GNlp
	eejJDbjQmxovlyMa/BzAD/CvanqWQ9eRcCNP9hR7lGhkvqx0Oy6kejKZ2qMEiuIUOTNTjRQKoo6
	JN5+JDWCIxOd1lqmyP7PIgXMwqINw555hxjZW5xcs1MnrdcNpA7tLU7DVulmO/0mVVlTy7GQv3u
	Uv15CZoJwms00DWD1c9C6fNrC55X5zYkAztdwvf9xCitW/WdG6Kbi3HXnpSsySq9XXHAxKkzdo2
	+qhGzxer6+KSiw8AgRNVKTp7zVUvfF4V6o01xUZxlxe9SR9T9/FZQr6PBI0XwyDM19P57WhRxa9
	j//2k2l3POXUsMkE3TwWvKfMGSmZuPyQgtypnI5LScFBKHIm69JW292naDD2Aj7I24xEJmUo00J
	p82dkFdT1OPd3wT6NPb6GFfUygml7FELtlrnJY6+vbr5DZPdi06Ye9RVEUBSbHcXCHt39fF1+r7
	2LfBoK8lCTwCBGJTcHr+0kIRwZQpZFK/yB9KKgGTofTYYArmmZaH3ZG6MBCTpSRyVlDgMs1zKbC
	NTgN6DfxZ2hterRXKUSj9uJJWE4unnP5C5w==
X-Received: by 2002:a17:906:4fd3:b0:c55:854a:55a7 with SMTP id a640c23a62f3a-c56a3569e7amr336205166b.10.1797591198693;
        Fri, 18 Dec 2026 02:53:18 -0800 (PST)
Received: from ?IPV6:2a02:8109:a307:d900:a859:8482:6dd6:ec44? ([2a02:8109:a307:d900:a859:8482:6dd6:ec44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf3ccsm257033966b.56.2026.12.18.02.53.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:53:18 -0800 (PST)
Message-ID: <9a708b40-5da8-4bdc-ae68-369af3e7d88b@gmail.com>
Date: Fri, 18 Dec 2026 10:53:17 +0000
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
Subject: Re: [PATCH bpf-next v2] libbpf: Fix double munmap() of vmlinux BTF on
 a parse error
To: Alan Maguire <almagui@kernel.org>, bpf@vger.kernel.org, ast@kernel.org,
 andrii@kernel.org, daniel@iogearbox.net, kernel-team@meta.com,
 eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
References: <20261216-btf_mmap_munmap-v2-1-4a30efa4127e@meta.com>
 <31a38d03-e071-4e5b-b06e-38dd8e1a6ec6@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <31a38d03-e071-4e5b-b06e-38dd8e1a6ec6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 7:11 PM, Alan Maguire wrote:
> On 12/16/26 12:22 PM, Mykyta Yatsenko wrote:
>> From: Mykyta Yatsenko <yatsenko@meta.com>
>>
>> If btf_new() fails to parse mmap()-ed vmlinux BTF, btf__free() unmaps
>> the data, and then btf_parse_raw_mmap() unmaps the same range again.
>> In a process with threads, another thread can map memory at this
>> address between the two calls. The second munmap() then removes the
>> new mapping, and the other thread gets SIGSEGV when it uses it.
>>
>> On failure, let only the caller unmap the data, as on a calloc()
>> failure in btf_new().
>>
>> Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
> 
> Is there a reason we can't get rid of the munmap() in btf_parse_raw_mmap(),
> and just have that function
> 
> 	return btf_new(data, st.st_size, base_btf, true);
> 
> (perhaps with a comment that the munmap happens on failure via btf__free())?

There is one path where btf__free() does not run: the calloc() of
struct btf at the start of btf_new(). If it fails, btf_new() returns
-ENOMEM before it takes the mapping. Without the munmap() in
btf_parse_raw_mmap(), that path leaks the mapping.

Your way works if btf_new() also unmaps on that failure:

	btf = calloc(1, sizeof(struct btf));
	if (!btf) {
		if (is_mmap)
			munmap((void *)data, size);
		return ERR_PTR(-ENOMEM);
	}

I kept the munmap() in btf_parse_raw_mmap(), so that one function
maps and unmaps the data, and btf_new() owns the data only when it
succeeds.

>> ---
>> Changes in v2:
>> - Remove the Fixes tag (Sashiko review).
>> - Link to v1: https://patch.msgid.link/20261215-btf_mmap_munmap-v1-1-a0cfc7d929a6@meta.com
>> ---
>>  tools/lib/bpf/btf.c | 5 +++++
>>  1 file changed, 5 insertions(+)
>>
>> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
>> index 189d0496db3b1..bd0c69eb0a500 100644
>> --- a/tools/lib/bpf/btf.c
>> +++ b/tools/lib/bpf/btf.c
>> @@ -1409,6 +1409,11 @@ static struct btf *btf_new(const void *data, __u32 size, struct btf *base_btf, b
>>  
>>  done:
>>  	if (err) {
>> +		/* the caller unmaps mmap()-ed data on error */
>> +		if (is_mmap) {
>> +			btf->raw_data = NULL;
>> +			btf->raw_data_is_mmap = false;
>> +		}
>>  		btf__free(btf);
>>  		return ERR_PTR(err);
>>  	}
>>
>> ---
>> base-commit: 28807e62a3406e8711b2ca7e5d89b2824bb463e5
>> change-id: 20261215-btf_mmap_munmap-5cc25eb64092
>>
>> Best regards,
>> --  
>> Mykyta Yatsenko <yatsenko@meta.com>
> 

