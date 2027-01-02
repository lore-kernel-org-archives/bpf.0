Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798910918;
	b=YntRtNIXJEEX+KIUbBkVlNSwGXruS5vPQ9/WpPbxhu5OF7ehdT8JLNPfW3s8cHCQNrkm
	 +lgSybDO6kbs7xUVxVNm0fOg+JTweI/YJPv28e6lShKyOMxU2hXNy0aGreGJIy2gbqVGS
	 DruSOQ54fFWl09nphoRYHCElc1+RNIJPISoIOjqJeU/bRicJgxUI2Fe4/Ef40LrLjR1Kz
	 K5QrzvAEzCQ5inc3E0D9wOnA36BYgAhz+3tltVpa3LgMUQL/4CIk4GeON5p/TEbQgHIed
	 DDFzsEZ2/OJrKpFKyCOjeQvtsp4A9pC0tXUEAm0FYLkbbU05DbJ0ogVw4dbfr2L5vGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798910918;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=OLmavGe7Q+t9gn3Wp78OflPFefAkcMGG8xM3PtoO3Ko=;
	b=rOzCmQn+yDovtQCE/kQJ8rmPDApcx9VSF19xl2ovs49sZM93ohqEBeakj2QLEdNS0xox
	 6WdYmlb/d/gqXIMLSl0LVJqqkNSrj3EtMSjUnxli69nQ1zt3GpX3orwAYs+/jBxXxJnav
	 wkWWJdS8m1plow5YCnCnv0gW2d5b8HINJjhUlDzKkJnNTDefuwozGpP+18AnY+RmXsDyi
	 H54BudsgzTAtpILUXAWlUOCq18WGufK/ur3wv2xPIcKA7jSYVzT4FfqAw+YCxbETYHDQQ
	 cariU8EEOhTxlML61RwHih/1gf19mZAQSniC+r2WArQg306tCMGKH/KJ16qlfl0gGMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=QifZJnra;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD684606A31F;
	Sat,  2 Jan 2027 17:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD684606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=QifZJnra
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=OLmavGe7Q+t9gn3Wp78OflPFefAkcMGG8xM3PtoO3Ko=; b=QifZJnraBzyfGC0DHKT2tjl58n
	Wc10y54reRr1CznRCLQ83vwS8uEYbNxwqxshAHm/1vIOOhUhB90fGuj5EvhraIsECQQ5g69r9SVZY
	rfVWVi0ICwV+RJD9qrzsZExF9aMdv+eoL0+k+U6Y1+B/V8penRZPf6ZAcGpEbz4f1BGQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xk2ts-0080QE-9v; Sat, 02 Jan 2027 18:28:16 +0100
Date: Sat, 2 Jan 2027 18:28:16 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Janis Edvarts Lacis <janislacis06@gmail.com>
Cc: netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	mst@redhat.com, eperezma@redhat.com, horms@kernel.org,
	magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
	sdf@fomichev.me, bjorn@kernel.org, ast@kernel.org,
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/8] tun: add AF_XDP TX zerocopy support for
 tap
Message-ID: <e7b92683-5af3-4069-b2a8-81c239108b4f@lunn.ch>
References: <20270101194538.934666-1-janislacis06@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>

On Fri, Jan 01, 2027 at 09:45:30PM +0200, Janis Edvarts Lacis wrote:
> This series implements AF_XDP zerocopy support for the tap driver. Some
> inspiration was taken from an old patch (and comments on it) by
> Yunjian Wang <wangyunjian@huawei.com>.
> Link to the patch:
>     https://lore.kernel.org/netdev/1709118356-133960-1-git-send-email-wangyunjian@huawei.com/
> 
> Performance testing was done on an AMD Ryzen 5 5600X host running
> Linux 7.4.0-rc7+ and QEMU 8.2.2. The guest ran Linux 6.8.0-155-generic
> with two vCPUs and a single virtio_net queue pair.
> 
> The host ran xdpsock with the following flags:
> 
>     `xdpsock --txonly -i <IFACE> -s {64|512|1024} -b <BATCH_SIZE>
>                 -N {-z|-c} -d 13`
> 
> The guest ran `xdp-bench <IFACE> drop` to measure pure
> throughput.
> 
> For single-packet batches, zerocopy improves throughput by up to 278%.
> For batch sizes of 32 and above, the improvement ranges from 28% to 44%.
> 
> Zerocopy throughput remains relatively insensitive to batch size
> across all tested packet sizes.
> 
> Full benchmark result table in Mpps:
> +-------+------+------+-------+------+------+-------+------+------+-------+
> |       |         64 B        |        512 B        |        1024 B       |
> +-------+------+------+-------+------+------+-------+------+------+-------+

Hi Janis

We are seeking LLM found bugs where XDP can pass packets which are
smaller than an Ethernet header, causing crashes in other parts of the
stack.

Please could you also test with invalid packet sizes and make sure
they are discarded, EINVAL, or something else sensible happens.

Thanks
	Andrew
