Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843194;
	b=FsiC6eSHuoLZeA6WtmUE436C/4J8WBUyMe445y3mOaGrBdraWy/yB+jP4/98QVlA8GO4
	 JUlvsNmYwPy5HUjrNPyki1XAcj7TDlGDmmimjWG7w709v2aMsz397osi7oFhVcECmNOhM
	 RspYfmMhAahC/Sq21meeN+wEs7NfZMUXJ0arn2Lki0WGBkq5x5Oc1L2tbpps+u87jK/tz
	 ZzP7lW0cPVUzOIpKIosN0Nk/2INev00zBQ9LJgSzuJshTSItrfqCtIsf5BHXaSy8TlXji
	 0AdmrJTM3Enn6giOdBjVB62CauLynx4764DjwkIUEd9GmUfG8T2s1hFRvRlERziptFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aLubpnNhLJjZ0/QAr7r78WAnk1kx7vuvMpfjJcAYCBI=;
	b=BPPakjlB+d3nvhT6ICUJBELSsI/ITfz0qlG9HpWqXI7765CQ4/zkGs5PY33+hllpfHoc
	 FipUMrvT1hquASXj/C/rwI+sb3/12OjWFE3LC5/A0olC1hPXcTJkQZeAeOoXmfMwI/hMb
	 NQNTEZxvs1/CAbZRpacriu3LKOT26brz0INy9sl/POBLGNPpMmA0+ED+g1QMXOyJimX3C
	 NE8Hg3uP7bs8VOpl1bXuKfY6Pf2B+mUdaLpoQuSTEujuUwd6yrWWwWG3r6X+5SVixo9/5
	 aJbz4JnI/4glJIS1qHoiTuurAfPuZlRaotI0RvsnDDciw9iIWxr3RotTmYleeV0No1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I10pCc0s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7B4606A323
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 19:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I10pCc0s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8373E1F00936;
	Wed,  9 Dec 2026 19:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843194;
	bh=aLubpnNhLJjZ0/QAr7r78WAnk1kx7vuvMpfjJcAYCBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I10pCc0so6PmcHXgI26Bd/X2XMDf++zIBsaFeQkZyxSt4hcgzTWuALt4JCX6rTuXr
	 KF4lrseq6y+FAtpJpGt2XFfQuIFw17ixWlTbRU4QWERVpXMQTnyI/+EdSi68eQ3d6W
	 2tYZyNEJZL9NTz/LukErF07o7RuQS1C2IQpq8MCAtd2keQPjOj4l2hDJtFEGCeEeDE
	 T2CuEbtOyMexty2dcEmrSE5zmooP4IKq8M+fMEwzVZHUx8jq/0ykmuWHbVeWCWAZC8
	 28b29vvYmsyFMA904SCS/jDpmEXyQD8oCK+OThHQZ0fqOEP1T8TqBkiHG6b2+OX3Jf
	 E36aFodnYFCcQ==
Message-ID: <sashiko-outbox-259424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 3/4] net: bql: provide support for dql
 coalescing for software interfaces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Schippers" <simon.schippers@tu-dortmund.de>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261208190531.72492-4-simon.schippers@tu-dortmund.de>
References: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
 <20261208190531.72492-4-simon.schippers@tu-dortmund.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:06:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: bql: chmod bypasses read-only byte_queue_limits/limit on
  bql_coal devs
- [Medium] net: bql: sysfs coal_step_shift reset races with
  __dql_completed_batched()
--

commit 0ad5b76eac70096c3078062bd126f7775a9befa4
Author: Simon Schippers <simon.schippers@tu-dortmund.de>

net: bql: provide support for dql coalescing for software interfaces

This commit exposes DQL completion coalescing to BQL via
netdev_tx_completed_queue_batched(), netif_set_bql_coalesce_usecs(), and the
per-queue byte_queue_limits/coal_usecs sysfs attribute.  It also resets
dql->coal_step_shift to 0 when coalescing is disabled or stall_thrs is
enabled, and marks byte_queue_limits/limit read-only on coalescing devices.

> diff --git a/net/core/net-sysfs.c b/net/core/net-sysfs.c
> index 33561b46b592c..7f8df4b864f56 100644
> --- a/net/core/net-sysfs.c
> +++ b/net/core/net-sysfs.c
> @@ -1633,6 +1633,12 @@ static ssize_t bql_set_stall_thrs(struct kobject *=
kobj, struct attribute *attr,
>  	smp_wmb();
>  	dql->stall_thrs =3D value;
> =20
> +	/* Let every completion keep last_reap current from now on, see
> +	 * dql_completed_batched()
> +	 */
> +	if (value)
> +		WRITE_ONCE(dql->coal_step_shift, 0);
> +
>  	return len;
>  }
> =20

[ ... ]

> +static ssize_t bql_set_coal_usecs(struct kobject *kobj, struct attribute=
 *attr,
> +				  struct netdev_queue *queue, const char *buf,
> +				  size_t len)
> +{
> +	unsigned int value;
> +	int err;
> +
> +	err =3D kstrtouint(buf, 10, &value);
> +	if (err < 0)
> +		return err;
> +
> +	if (value > DQL_COAL_MAX_USECS)
> +		return -EINVAL;
> +
> +	WRITE_ONCE(queue->dql.coal_usecs, value);
> +
> +	/* Pass every completion on from now on, see dql_completed_batched() */
> +	if (!value)
> +		WRITE_ONCE(queue->dql.coal_step_shift, 0);
> +
> +	return len;
> +}

[Severity: Medium]
Can __dql_completed_batched() overwrite the coal_step_shift reset back to a
non-zero shift?

CPU0                                CPU1
__dql_completed_batched()
  usecs =3D READ_ONCE(dql->coal_usecs)
  ...
  dql_completed(dql, pending)
                                    bql_set_coal_usecs(..., "0")
                                      WRITE_ONCE(dql->coal_usecs, 0)
                                      WRITE_ONCE(dql->coal_step_shift, 0)
  if (usecs && !READ_ONCE(dql->stall_thrs))
    WRITE_ONCE(dql->coal_step_shift,
               fls(dql->limit >> 4))  <-- clobbers reset

With coalescing disabled, completions then remain held in dql->coal_pending
for up to a step of limit/16 to limit/8 bytes instead of flushing on every
completion.

The same race happens with bql_set_stall_thrs() when __dql_completed_batche=
d()
reads stall_thrs before the unmarked dql->stall_thrs store and shift reset.
Because the hold path checks !READ_ONCE(dql->coal_step_shift), dql->last_re=
ap
is not refreshed until the next flush, causing spurious stall reports.

Neither sysfs setter orders the coal_usecs or stall_thrs store before
clearing coal_step_shift, so weakly ordered CPUs can also see the zero shift
before the updated setting.

[ ... ]

> +static umode_t dql_attr_is_visible(struct kobject *kobj,
> +				   struct attribute *attr, int n)
> +{
> +	struct netdev_queue *queue =3D to_netdev_queue(kobj);
> +
> +	if (attr =3D=3D &bql_coal_usecs_attribute.attr && !queue->dev->bql_coal)
> +		return 0;
> +
> +	/* The starvation flush in dql_completed_batched() relies on ->limit
> +	 * only being changed by DQL itself, or a held-back batch can keep the
> +	 * queue stopped.
> +	 */
> +	if (attr =3D=3D &bql_limit_attribute.attr && queue->dev->bql_coal)
> +		return 0444;
> +
> +	return attr->mode;
> +}

[Severity: Medium]
Can userspace bypass the read-only mode on byte_queue_limits/limit via
chmod?

dql_attr_is_visible() only sets the initial mode to 0444, while
bql_limit_attribute keeps .store =3D bql_set_limit and
sysfs_add_file_mode_ns() still attaches sysfs_file_kfops_rw because
netdev_queue_sysfs_ops defines .store.

The file owner can chmod u+w the attribute and write a higher dql->limit
without updating dql->adj_limit, allowing held-back completions to satisfy
pending <=3D dql->limit and leave a stopped TX queue stuck in
__QUEUE_STATE_STACK_XOFF.

Rejecting writes in bql_set_limit() when queue->dev->bql_coal is set (or
exposing a read-only attribute without .store) would enforce this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208190531.7249=
2-1-simon.schippers@tu-dortmund.de?part=3D3
