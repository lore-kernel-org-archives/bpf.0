Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534693;
	b=Ym+mJRNXR/vcGQc8q20WirkJhSyu1+qykMwboKH6An3KGAWag1bauqVxyybjL9otnmfF
	 ZvsRPVlxVpJ1XqOzfjq5pHUx9T5kapwXonoDC/Oux2CjNm2V0a/PSdYZMhFlpXwGD5GbM
	 m3aADdDC4VNdpEk8IFScvS3urAUCf22EUJVxzNN5KascXqP7CuKn+ZWAgtS91iYmPAX81
	 9a96iKnUnTOz6iaf8r+ngO3sIUUooy9NkNdwe6LM5I00gA8xnrtmHl95JfQUVIe1hXgwG
	 emK/n9lYeQ+dXBE9Yw0IuV1NETe09LKeERlbb/VxsdiNeamoOs62I3KGX4D++8Mp2Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534693;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=hqHPmwufOeo5uQzjxBvYR1A3HFWb3W7K+t5I4dVDT68=;
	b=FO+AAAZcWrNsUX5p3X7clc74hq+brk4YVJhFjyMMG00BevxZqzEQfxgLxoO+u+Hv8GQu
	 D565hwfdPj4NK4g8pVvLyr1MLov6GwxRP3FCdaF9dtI4XRi2aMQOlgF4CXKuTA4Fcrda/
	 0WigpI1TIQgcYCLBbHWlOhISYGm1G9tD+Er33nAGGFJTCd4o8/yIjT5hsBhO8WNPr3s+g
	 psXzmA0ndRZYV5uKUi45BPRaOfq9smBQI3Z+494T2AtxEekOJ6E1aCVe8YfxHypBMkYPZ
	 DvOKv151JFBtl4qE8hcIn5FljPSp613aZ9R610M2vbjrO5YtwymtXdSFCEneXejadBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKivZKfz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AD8606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 19:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKivZKfz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC0491F000D9;
	Thu, 17 Dec 2026 19:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534692;
	bh=hqHPmwufOeo5uQzjxBvYR1A3HFWb3W7K+t5I4dVDT68=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aKivZKfz+JEyfkC5yWe8cCV+Xdcve9tQEsqy+Q9ZcsKtsqqxFfdKDE94UwyeVDm4B
	 ISk6DtXtTzan7JMQoMCf9fCoLe7n5KTZck4qycu+MMbQLYQaib8Ew/PPPIVGcF1ZJY
	 U5XsBWY3RPElXKd7Z1bCLalDhP/8914THNiCKxIFOqXDa2JYT5kyGVfh7QYErFlc7Z
	 K2H3tOBZ5x80vOm1w0Cs+aidgref1Uaae12EdsJTS7luxw/O9cVkfGI4Qau5EtU80h
	 PKyZQUoHdXqWMvrb2RZB5scdxKQqD3DefPCuJcxtfgob+L70FPmal3e8E9fZO1hfQb
	 XjYIHkGlOZphw==
Message-ID: <31a38d03-e071-4e5b-b06e-38dd8e1a6ec6@kernel.org>
Date: Thu, 17 Dec 2026 19:11:29 +0000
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
To: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org,
 ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
 kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
References: <20261216-btf_mmap_munmap-v2-1-4a30efa4127e@meta.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261216-btf_mmap_munmap-v2-1-4a30efa4127e@meta.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 12:22 PM, Mykyta Yatsenko wrote:
> From: Mykyta Yatsenko <yatsenko@meta.com>
> 
> If btf_new() fails to parse mmap()-ed vmlinux BTF, btf__free() unmaps
> the data, and then btf_parse_raw_mmap() unmaps the same range again.
> In a process with threads, another thread can map memory at this
> address between the two calls. The second munmap() then removes the
> new mapping, and the other thread gets SIGSEGV when it uses it.
> 
> On failure, let only the caller unmap the data, as on a calloc()
> failure in btf_new().
> 
> Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>

Is there a reason we can't get rid of the munmap() in btf_parse_raw_mmap(),
and just have that function

	return btf_new(data, st.st_size, base_btf, true);

(perhaps with a comment that the munmap happens on failure via btf__free())?
> ---
> Changes in v2:
> - Remove the Fixes tag (Sashiko review).
> - Link to v1: https://patch.msgid.link/20261215-btf_mmap_munmap-v1-1-a0cfc7d929a6@meta.com
> ---
>  tools/lib/bpf/btf.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> index 189d0496db3b1..bd0c69eb0a500 100644
> --- a/tools/lib/bpf/btf.c
> +++ b/tools/lib/bpf/btf.c
> @@ -1409,6 +1409,11 @@ static struct btf *btf_new(const void *data, __u32 size, struct btf *base_btf, b
>  
>  done:
>  	if (err) {
> +		/* the caller unmaps mmap()-ed data on error */
> +		if (is_mmap) {
> +			btf->raw_data = NULL;
> +			btf->raw_data_is_mmap = false;
> +		}
>  		btf__free(btf);
>  		return ERR_PTR(err);
>  	}
> 
> ---
> base-commit: 28807e62a3406e8711b2ca7e5d89b2824bb463e5
> change-id: 20261215-btf_mmap_munmap-5cc25eb64092
> 
> Best regards,
> --  
> Mykyta Yatsenko <yatsenko@meta.com>

