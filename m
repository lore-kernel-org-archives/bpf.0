Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697579;
	b=jb7zuCcQMfTY85GWnomLff35Vf9nPU4tc0Z/eG1Zm9xrdRvnVw4WINE7iMK1Myad1CZA
	 RuLriamLVyhgSCsGW7NEJ/LoqnoYv1xMeIMSGWqKCyvIxEx3GDlY6N0S27gZNIOxWcdKJ
	 NI8POzSXmDCrsxiipRv2Cs0/gLbXH2e1fI3eqGhoADRpqib7oVLn6Y5icTIEO+MovJXp7
	 xZFYYKPX1jiokXVTQn9P03gYAZu+pgEFd8VD8vqD6+vLHDvDKY6dtuKcdlSSicLei5QSH
	 kdfVOz2ZvH+4tSaXDbyA+icucHOF8ROdyYa68Sa8ylZbe4HE5TTURS/gbOu3wYYFm3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=InF6ZB4gHpgdI5RaL2MJuxhEtOEa0Nls1SYEr2VJNi4=;
	b=ayBHK1MG7RzCyWGskTRJK+/kmAWtZVRPxMXElvHZqW6ru/WgB02Gw9JurG87kfuctR7S
	 3VKSCa7TrRWTGr0LnPNlQCQyLFUX+CD3YxmcgJ6/whGIHQDU0P/1j2VE63AGMCdNQ6LXa
	 wXN8acw/C0LiLxIIVMw01cFNL4Hzqq0cgVVfT/A2IQvNl9Y0Pi3hgRM7zwzP22xoJATsr
	 /QxUDXCqlBl5JCAXrIcdybZdP6Ytn9jG4XxWLmuDY/sso+5n29Szc5keQQ8dqUF+++I9d
	 7Ds3L79a8b+GY7Yh5tAhom7hJVNKqipvR8jvreYb+826ehNPLEYy6p1O/dXXH6vu5ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgQRU1dy;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B839D606A33A
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 02:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B839D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgQRU1dy
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f01f296937so29572325ad.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 18:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796697578; x=1797302378; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=InF6ZB4gHpgdI5RaL2MJuxhEtOEa0Nls1SYEr2VJNi4=;
        b=EgQRU1dyXmgD0z4398LTRoO0i0HJT14gsrNqfZGDZTpuRZ41bCGbGnJbByNb+KfkvB
         F8zOKllQvsUNxRRYz86ye8R3ePHbY7GoaoL+Dgo/QnRQgnc8oCrM7S0utG24p3dvFnAz
         zb3Vi4nSRhYtU1ic0r9chgPRCYSLC+iK9n/FOsuUonfqwT6rVjB2/26ndMX3V9DyxJwA
         XSjdBR37pW3mTNt0YDmA7evElGV2SuVDHMSNeufKsuoKjU/+7KBz/3Ndve1w+vPw1g6e
         bU8q1R9VlvcX7h3nNZK2AcQxncu88M25ep8/UiN8ZSlMGjyKyoQxAu1TnEkZ498Oj7KW
         TOiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697578; x=1797302378;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=InF6ZB4gHpgdI5RaL2MJuxhEtOEa0Nls1SYEr2VJNi4=;
        b=uixC8NJiu7hGK7V1IXBcnU+JVpYCniV3bl4ejoeF8Uwk9/F2KJeDBIBc9pbs8jZbq9
         zpEkS+LvnW2AztS/RZRElLoQ+WrT/qMuDin5UvJMzOI0ZR+Be1T9qPd7EJXQwRnUxIlI
         LwXx3ZnDGLXhFYA9vxOlTYE9tyO0lCcxGuT1POrJqMEaf5ZiG908olgA98f0jpAaS/3w
         vAJ8v85eWQAdHY2Djzoxn0lVYYi44R7vrgah/kVvQkKaJDrGi47KQxlOjpwBBFjxzOw4
         ICeDYgIaBw6VEQ7osnFpCT3F9+d2TlRIqm9B68/i9Y1PxbFmnN+StMeoKynye6MSEev2
         P0nQ==
X-Gm-Message-State: AB4q+uEhtfCjHBTS89v9bgg54md3LALauxk3SYzjyIEvkSMKmgd7khDL
	un7f+ydhiehcsty9rh+B2QyL93kh8CFB9R2eoRcUW8knxOJ0S5jqlK7a
X-Gm-Gg: AZFdTZe5nxfSazK2cROJgP661VIv8TfqitqN4d3BkpZHVAqGpzmr87DhUmW4gOuLcLl
	Rz+Sa8QUeYSlOzIErqE5+v2ps8185tw76Ed2UrkyH6mYdqQJ7GmLnGJqLN2WuVBv3b45yFeSZEP
	T2MEfJtlwR9P2nVS9ma9rXy6jokjLIXnSSb+fZNozNwuxCA0apnc9EBDrXhITpcbvZEsvBb/0cL
	SehFJqh1Lsr/eXMsEsSCZD61r0e6MrCQcL0DB8ZA/gLcZ9ffTjoYYpgI4JPB0g9MmzdjjMcJ/Qz
	yNBZXRueCASrXbM1iKN1MJ6X18TGd8IT726Jb36n30jPxV/3s78qDegOh9UNU+BsYgSf7nWixCR
	7IgFIUd6Nr8B0/RtTV51A57J9pNMLioGAzf2cKwWuyG6k0vLzOl2Z+w11Mlwyv2Q8VqFIyEdOPM
	mennhNn4+261zY8H5ZeOmN/ygqfDl+yj2so3AD+vn70eOWq8dej27+S2ReeUWDvL9MGB5jMOPXg
	BYdJjBw9ovm2/xbduNk/NqChitv858xXjApNw8K+l1224WPrD303Ih28QY6KlbknwZ/TW859tK+
	Pw/6Ig3Wr7nojv9SqzrEqkcGxNIN9il9AjmLwrR6HOd7wlujZP2tNPWlGZp0VjhUPuvi7669jmR
	7qhL82ygFWKa+llQOm29ffqaH6beIB1opv7c=
X-Received: by 2002:a17:90b:590f:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b5e06846a0mr11252156a91.39.1796697577991;
        Mon, 07 Dec 2026 18:39:37 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca88sm1772838a91.3.2026.12.07.18.39.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 18:39:37 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 02:39:36 +0000
Message-Id: <DNF04W61TCGH.P1DUPLYG91Y9@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <kuba@kernel.org>, <bhelgaas@google.com>,
 <robin.murphy@arm.com>, <saeedm@nvidia.com>, <leonro@nvidia.com>,
 <tariqt@nvidia.com>, <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 04/12] net: bpf_nic: Add the PCI driver
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Greg KH" <gregkh@linuxfoundation.org>
In-Reply-To: <2026120844-marlin-abroad-828f@gregkh>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-5-alexei.starovoitov@gmail.com> <2026120844-marlin-abroad-828f@gregkh>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 04:01 PM Greg KH <gregkh@linuxfoundation.org> wrote:
>> Add the PCI driver. It owns BAR 0 and the MSI-X vectors. It has no table
>> of devices, and binds through driver_override.
>
> Ugh, really?  We are trying to get rid of driver_override and want to
> taint when that happens.  Please use a real pci device table, that way
> you get all the proper functionality of autoloading and the like.

I cut autoloading out of v1 to minimize the diff.
I didn't realize driver_override is frowned upon.
Will drop and use real pci table.

Say, vmlinux ships with two drivers: mlx5_core and bpf-mlx5.
The question is which driver takes the card.
xe and i915 had the same problem, so I'm thinking to do what xe did:

  bpf_nic.force_probe=0000:01:00.0       this PCI function
  bpf_nic.force_probe=pci:15b3:a2dc      all devices with this ID
  bpf_nic.force_probe=*                  all devices in the table

It can be a comma separated list with kconfig default.
bpf_nic_probe() will be built into vmlinux and gets to probe the device first:
- if bpf_nic.force_probe -> load bpf_prog
- else -> ENODEV, mlx5_core takes the device

By default the list is empty and mlx5_core takes all devices.

> Otherwise you are attempting to do all of that in userspace and that's
> only going to cause problems in the long term (i.e. look at the mess
> that dpdk and virtio does with overrides...)

I don't quite get the dpdk concern. People used it forever and
will keep using it. The only way linux can compete is to be better:
more flexible, faster, etc.

I doubt bpf-nic will eat dpdk's lunch. There will be user space networking
anyway, but it will make it a lot less appealing.
The key advantage of dpdk is NIC in userpsace, so it doesn't crash the kernel.
That's what bpf_nic is aiming at: safe(r) NIC drivers.
They will be built into vmlinux as light skeleton,
so users get them out of the box and enable with bpf_nic.force_probe.

But the bugs will be found and we need to fix them in minutes without
affecting user space (1 second to replace the bpf_nic is imo amazing
result). This bpf_nic_mlx5 user space binary will do BPF_LINK_UPDATE
to replace bpf progs and won't touch PCI.

dpdk folks might be able to do such 'live NIC upgrade' too one day,
but they don't have it today and that's where good-ol-linux takes the edge.

