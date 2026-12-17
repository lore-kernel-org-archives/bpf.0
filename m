Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797490797;
	b=5b2ZEzUvfoUrCeiZIAeXbCWmbP1ktUh4MsJaHclajQL4lBgFFx58DIDyx3BIuOqb9p/g
	 t5oWYCPf9TfBJbIaFamywUSRlPGCG/7LgGLvFA3h1c8DLwOEQehEiNEqeq5bD1ry4SjRG
	 gAda4J4EL66n0YYRVnXFKog+pgadbnFOPBIKEb/nyWb/pFAI/O5sUaomizQT5BcGpjIyM
	 yBSTUXzMoqqg2KDM3ZrlZ0PsweIPjGttyVRtFYPJoYc+K5BzLd1ZPVWqo4GSPCL/oe9Na
	 SDsKJAxTzi4rkC3JL32f+L8zdoqQ6Fy8Pto8fThzcYknd3GkRBCfPgCHjmXsG6AtPdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6KNY0huL6ViKSjB8L4bxAirAGz5cSStxp5eH7qS1AHE=;
	b=NM+dIeC9UutCbGiBS8P2L9vc129CkN4+WhBQhtn/pgAydmF1D+h7OpFcSfghKhEuNPKM
	 h3YUh523jYYWQc3Xe08y5JZ51t8NCQlJ/IU6p3CqjNf0mfwdCJD9fm6bHoZmSFOS1Y2+l
	 fuq5Mq4N7J93Mx3NoPdKSvl29bXqyIeaVSV6d8cWhFaCt0v5fI5qbrLYfq7rrtmbev042
	 gyqRwfRY7Vbzb3mjLA7ugueXzz5FOAzsQdt04+kJ5kNXa0xtNcrVVRsHZSBPnxAy6UwYV
	 XjEzPJGbFjYVR5L3/tsrSNMsZBUVvQWmVAwqzE2kHvBEwgpBlHXKh4Y7d68/GClC5FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwnwIfLO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2E9606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 06:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC2E9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwnwIfLO
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94b0361b7cfso44026785a.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 22:59:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797490796; cv=none;
        d=google.com; s=arc-20260327;
        b=ZxcR81blZvyZBbPXr64MSV/7/VRSoE0bjKdOfZPzp3Bwx1VKlMEmeD78N4yWT2VMWS
         Z5rtBnjSmNOIoKE+s3b7oP66xKVNefTJd9MuV3XFKW2rVNiAQf2SJM1F5ABqLoSUDcWt
         AzXA4OLEz6bZiJjAeXK6xL4GsE/RJjP8Za2YOePX9dbpE76isKxnX44nyIAejVXgqK49
         4w+1etgUOJBODGSSvev8XAtv0TMH6cOApTCDDVuntYrUL0uLNEMFM3UB3X+jvsn4cGed
         L5v1Vp1nsAi/xxpefZ41i1o6qzFxwvY90IrXzpaJ+kEmwXQ2RrJgmPIj92NVNEp6OwAa
         n5dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6KNY0huL6ViKSjB8L4bxAirAGz5cSStxp5eH7qS1AHE=;
        fh=Fz/p7ShPlo3/KOuXo7UzeOOn4kqfH1V3n2NySxsQd0s=;
        b=DwM/2W3S+25mdRLOPmC9kSe75O1vF6vZE1OpuHwMjrOEYKW5MT+4A96rh3DMgrPiIr
         Ou2ekturfEp5speuMRntgbHqwdc1IOX9frm8GY3z37XWm1T2K6CGFvW59/P0Sib2mH/Q
         hbksV1sxusnGZQZ9YlvdJNAQkQpOvi7rCWo9fkb1hYJwSIjyd8UfJ+fscq/wPd0Na4g9
         VuO5OP64lXGaSyzoO0zwOBVEdY9BBxrL/upYAG4wbRPxFMXWAXlEgGRnunmXteSOCaZt
         X4A7Ej1prNtyJPlp/K2vDJfO125C0FVGgKOU6QFvbbeOjnFTaiN2IsAC2ZhGoDKIULBt
         nzCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490796; x=1798095596; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6KNY0huL6ViKSjB8L4bxAirAGz5cSStxp5eH7qS1AHE=;
        b=BwnwIfLOkBxiO1qYNXuGkfk0G4WJb8fG04/NXCpdLX1PBgLCpHZCgw+dsy1yUnEKGD
         3Q7cd2KFicOemYj7zQipETn6iDMSGrnjRUv8mk/Mx1drqBbSlFkdx7w2kiHWsSva3FjX
         3kwnShkiut2eN5R1voQdKdl/NctXF8fQG6hRtWYMqCRtK8Ft1EbhyhPOdCX2emA6EXu3
         X9tbdJEEiJqmhLpupCzwgYyCgKG41DPiIsj6rCVMFCxdp5AG2z+TzfqyFWjlUVbuLmwg
         Orxp8Iu2XpD/4LfjPRlchuV1hwEO68uK/4DAA2uY1Gj+j+libL8QrhiGEbNdxQpioMuA
         9k9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490796; x=1798095596;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6KNY0huL6ViKSjB8L4bxAirAGz5cSStxp5eH7qS1AHE=;
        b=nBbrkrgGQcISQ1Ou56yrI97q1JkAxH6yGwp/1DHP+6J2Mj0Cr8W/MxVRqQZkgHClxJ
         krKq8XIH1Te5VHaLdq73FUfmHxHlkFXfCg5V9aWO6KxIqUmpYPNukFTIqd6YaTPrRgzN
         DP//3xeEFSPFOKID7e9T7TTs6+HieC8CmyvFemJwlA8i/K1i+56MOa3WZYtqJke+pIQH
         e1cqwP47IHf78+9DCVzjscF168gVfquz4k5wNWgOiM6BotY3m4qCM313CX13cuG1Z9ch
         4oxErhXXdDVO+2O/C0NVHHluVIlmvhnq9Do/Rym3O7GVVMIos06oUSKqAes+srPQ6pTN
         wlAA==
X-Forwarded-Encrypted: i=1; AL+hErG8RkyLitptZhA5Oi0ggcHsjIJ/Kv7qFbup/ZA9lPaEHvADGYDkOGrbtWX/t3qLP3qaOkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg4bN/C7Csek2XYaCB1elA9TXXz9vlg/AZQ929dolEcDsL6lnW
	lJz+0OGV5RVdoPFK+xVFl3qjayhTzdNP/U+6HrWrAlKeVMGztKe1YibFGk56bMR7FEuM8SX8BnG
	bf4FiF3mGSklVsjJmE+5NSPsElyZklGU=
X-Gm-Gg: AZFdTZfm4ixhhJDnAfbQIU11lBnwE8SxPmMScUvSFH8btvblpm+SGfJCjRn5zdKrZOP
	9+SMkndDzs72n5tUPAZ1R10ULZnRzWv1N0fZV5EfqQN+rI1cZt4YA5ZfRVRVBCMvXQLqNsLlzg7
	8ZBCMcGxAQRqmeQnN34SOfABOP0uTc53uU90PMfiTr1rzdotRJMjQ7J0Z9vWs4H7aYsns1XiIqV
	BLfub8ATOi5wb0uYx3bNIppX6w6MS52W58dCTw7MPlfQjYSNF+Uy/T1PzlS35Z/R953vkrgrTRA
	Wi0lzM5VNPi520hJGBnwS4ndKqRIAFbteJoK8mjrlhir9DkMayJXS2UdyLEAHe2AHB3rnvTRoUE
	1Ml6ScnzEb8GwKnmBCpMt86zIOqL3vczYU5dUA7Thf7opJsJShC4YRrXBMHU=
X-Received: by 2002:a05:620a:a181:20b0:94a:7c60:961a with SMTP id
 af79cd13be357-94f11d04eb0mr89865185a.17.1797490795633; Wed, 16 Dec 2026
 22:59:55 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 22:59:55 -0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lian Wang <lianux.mm@gmail.com>
Date: Wed, 16 Dec 2026 22:59:55 -0800
X-Gm-Features: Aa3M54oDHij2_DnZpWIXFDQ6FkQmElK-fdtcJyv9A6n5OOWGjA90Ayc63N0uwWE
Message-ID: <CAD1ZK4bFLup-aPQk_vJMncxaSL+3RDDvoXDL=Pc5tPSPVqmo2A@mail.gmail.com>
Subject: [RFC] bpf, mm: Prefer expendable batch jobs within a memcg OOM domain
To: Ben Gardon <bgardon@google.com>, Roman Gushchin <roman.gushchin@linux.dev>
Cc: Chris Down <chris@chrisdown.name>, Alexei Starovoitov <ast@kernel.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ben, Roman,

Would a policy example that prefers restartable batch jobs be useful
alongside the reactive OOM policy in v5 [1]?

Consider three leaves under a shared memory.max limit. A runs a
latency-sensitive service, B an ordinary job and C a batch job we
can restart cheaply. With A marked AVOID, B and C still compete on
reclaim activity and usage. Marking B AVOID too puts it on a par
with A. I'd like to express that C should go first while keeping B
ahead of A if more memory is needed.

I tried one extra comparison in the BPF policy from 09/13. A
workload manager records the cgroup ID of the OOM domain in a map
keyed by the batch leaf's cgroup ID. For a memcg OOM, the policy
compares that value with the ID of oc->memcg. A match gives the
leaf priority for eviction only if its effective preference is NONE.

    listed NONE, then other NONE, then AVOID

I kept the OMIT and task eligibility checks and the pgscan delta
and usage comparison within each tier. The list only affects
ranking. It leaves group kills and native fallback unchanged.

The interesting part was what happened on retry. With C listed,
the policy picked C first in both workloads below. On the posted
v5 kernel, B still died every time.

I used three anonymous memory workers on an 8-vCPU arm64 guest,
one process per leaf, separate mms, oom_score_adj 0, no swap and
memory.oom.group off throughout. I attached the policy to the
parent, limited to 64 MiB, and marked A AVOID. Two workers faulted
in their memory and slept. The third faulted in 1 MiB chunks.

Each row is 30 runs. Letters give the order of victims, so CB
means C was killed and then B. I checked the kernel log, wait
status, memory.events.local and whether the allocating worker
finished faulting in its entire request.

    A holds 8 MiB, C holds 16 MiB, B requests 48 MiB

                         victims           B finished
    v5                   B x30                 0/30
    v5 + list C          CB x30                0/30
    WITH_DEAD            B x30                 0/30
    WITH_DEAD + list C   C x25, CB x5         25/30

    B holds 16 MiB, C holds 12 MiB, A requests 44 MiB

                         victims           A finished   B survived
    v5                   BC x3, BCA x27        3/30         0/30
    v5 + list C          CB x17, CBA x13      17/30         0/30
    WITH_DEAD            B x27, BC x3         30/30         0/30
    WITH_DEAD + list C   C x24, CB x6         30/30        24/30

WITH_DEAD is a separate local change following ff056011e9f7
("mm: memcontrol: don't lose track of exiting OOM victims"). I
allowed CSS_TASK_ITER_PROCS | CSS_TASK_ITER_WITH_DEAD in the BPF
iterator and used it only in mem_cgroup_has_oom_target(). The
candidate walks still use CSS_TASK_ITER_PROCS.

In a separate two-worker test I saw PROCS skip an exiting victim
with signal->live at zero, MMF_OOM_SKIP clear and 9,981 pages of
RSS. Keeping it visible lets the policy back off. This still leaves
a window where MMF_OOM_SKIP is set and RSS is zero but the parent
is at its limit. I saw that too in a separate instrumented run.

In the first workload, removing C's entry before B started or
giving it the wrong domain ID restored the original choice of B.
When B hit its own 24 MiB limit, both siblings survived. Raising
B's request to 72 MiB under the shared limit still led to C then B
with the list and WITH_DEAD. Each control behaved that way in all
30 runs.

Ben, could we use the same job metadata as the watermark policy
you outlined [2], with separate opt-ins for reactive ranking and
proactive termination? A real charge failure still needs to make
progress if C has gone away. For a proactive request naming a
specific task, I'd drop the request if it has exited or moved out
of the selected leaf.

Would you be open to the iterator change separately? For the
ranking experiment I'd start with a selftest policy and leave the
built-in defaults and cgroup ABI alone.

[1] https://lore.kernel.org/bpf/20261209183232.2129429-1-bgardon@google.com/
[2] https://lore.kernel.org/bpf/CANgfPd-DjaKf+RQ76GNi6WfiuY=2n_DryM=ohXXPyPQuW9by4A@mail.gmail.com/

Thanks,
Lian Wang
