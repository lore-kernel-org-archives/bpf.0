Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798429234;
	b=HJD9zo1owSxNAmG7Attv4ogDH7iGv9xYkpskVMu2VcsbTI9vHPKVbbP3+DpRzGfywzvu
	 OznX/NpXlrw1NQ3w+fEq4dKi2mzwRcXOXjB/wLZNsV5o8ygrPof+i+4t5mQOcJJUWh62t
	 ii2IGFsWWpD294spj8UvSGaNQbTv1sgCfs8A8npbCIEINyCPVouiOFknln4MMfZcWRAA6
	 g0FeKlzzAApz5wLIox4+VkT/RQHy6mxONcu+h2vUzezAChm8ShlyMfT9WlO9a+sogQE0x
	 5m/HvbVQ34CbiH6atbw4N9/oDaAPixSTmnUmjkNzRb5gFzAKZWXf4zQ39hNa+oFcMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429234;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=7Gc09nB89PyD7HyE3aq2RjJRwmqFUvHHvw9wFxSqVEk=;
	b=QKn556FAq4Zpzwcfix91vGuvcpCNQbOK2Q/TinxMbIe8ZHWxRGDNvJRBEgad+3w9r4O5
	 2n1/AIjTSPj6/wOzouJehzpZes3Ywq9EZR17CCTuFOfONzPlStdTT0oI/Krm7E686KNUV
	 Dl2zVUkkFjvQ84pI8BeRfyF/sYDu1pAaopNp94OYwRqIsDMUl2SoVHFjweTE0KUM2dwsQ
	 QIlJDqImoHIPRK6sXdFRf/3lFpCb7kwvE2pF8lD3KZ/fjAva0MxsAXrLkXQBE2xcxYONi
	 fOT6AFjzE4FZwCUxI8dgS0orTpMPih6COvNlw00zMgdySCvU/OhXDOU+21PLCSrjoXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=fRziC101;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=G+MpNDF4;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp-2015.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C12BF606A31F;
	Mon, 28 Dec 2026 03:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=fRziC101;
	dkim=pass (2048-bit key) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=G+MpNDF4
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BS3do8M004859;
	Mon, 28 Dec 2026 04:39:56 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 0EB1F121E20;
	Mon, 28 Dec 2026 04:39:46 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1798429186; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7Gc09nB89PyD7HyE3aq2RjJRwmqFUvHHvw9wFxSqVEk=;
	b=fRziC101VUVr56bwwamUL3C94o7wFeC5oY9pIIGh+JpUHxqTdSTQn70sPqIawYJ8xWTG9H
	nDTlw1wUL79UmHAg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1798429186; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7Gc09nB89PyD7HyE3aq2RjJRwmqFUvHHvw9wFxSqVEk=;
	b=G+MpNDF4wbDVSWq5EnaNeP7PuYJ88pZWUSm6jcExX7ep3VyO5j3NNS5SxeF+9jdy2j+Rwx
	lqgmPK4DbZr1+iJ7lTNk/wHgDOKDJmlmxBwevnwD3XqSE1NdZpn+NuD34iendegFhwhz43
	KYuWBmu/ZraRAnGlNWu9FOp0UvLTNN7vauYShz2hC2buysnSqLOkAvDw+uK9XiQBvxomLQ
	JFgyWGWrQRtjpC3bwmEdFD0PsWSr8Y3pw2GfvKhNqhwgG1KdUo4FunTmF0M5TofeY7UtHL
	C0iOOHXz3vu2TxxPRX9rT7oRJ5XVGdvbdHueEVEe/JQ602LrG7LPd6feYCK+fA==
Date: Mon, 28 Dec 2026 04:39:45 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Lee Keon-Hyeong <leegun25@proton.me>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        willemb@google.com, horms@kernel.org, ast@kernel.org,
        daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
        memxor@gmail.com, martin.lau@linux.dev, john.fastabend@gmail.com,
        sdf@fomichev.me, stefano.salsano@uniroma2.it, hangbin.liu@linux.dev,
        Andrea Mayer
 <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net v2 2/2] selftests/bpf: test local delivery after
 End.DT6 decapsulation
Message-Id: <20261228043945.9d110050df1eb28552961576@uniroma2.it>
In-Reply-To: <20261222190943.162435-2-leegun25@proton.me>
References: <20261222190943.162435-1-leegun25@proton.me>
 <20261222190943.162435-2-leegun25@proton.me>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Tue, 22 Dec 2026 19:10:00 +0000
Lee Keon-Hyeong <leegun25@proton.me> wrote:

> Add an End.DT6 subtest alongside the existing forwarding test.
> Verify UDP payload delivery in NS5 after End.BPF decapsulation.

Hi Lee,

>
> Use a VRF local route because seg6_lookup_nexthop() rejects
> loopback routes.
>
> Tested in QEMU on net/main (8092f60a2062). The new subtest fails
> on the unpatched and v1 kernels and passes after the fix.
> The existing forwarding subtest passes on all three kernels.

Nit: "v1 kernels" will not be clear in the git log. It would help to say
what v1 fixed.

>
> Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
> ---
> Changes in v2:
> - New patch.
> [snip]
> diff --git a/tools/testing/selftests/bpf/progs/test_lwt_seg6local.c b/tools/testing/selftests/bpf/progs/test_lwt_seg6local.c
> index fed66f36a..c550154e9 100644
> --- a/tools/testing/selftests/bpf/progs/test_lwt_seg6local.c
> +++ b/tools/testing/selftests/bpf/progs/test_lwt_seg6local.c
> @@ -425,4 +425,16 @@ int __inspect_t(struct __sk_buff *skb)
>  	return BPF_REDIRECT;
>  }
>  
> +SEC("end_dt6")
> +int __end_dt6(struct __sk_buff *skb)
> +{
> +	int table = 118;
> +
> +	if (bpf_lwt_seg6_action(skb, SEG6_LOCAL_ACTION_END_DT6,
> +				&table, sizeof(table)))
> +		return BPF_DROP;
> +
> +	return BPF_REDIRECT;
> +}

As Sashiko points out [1], the new subtest does not cover the IP6CB reset.
It also passes here with that reset removed. It looks reasonable to extend
the test in v3 to cover the reset too.

[1] https://lore.kernel.org/r/sashiko-outbox-286543@kernel.org

> [snip]

Thanks,
Andrea
